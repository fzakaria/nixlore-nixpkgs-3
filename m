From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vim-terraform plugin breaks neovim's manifest generation.
Date: Sun, 04 Aug 2019 01:07:52 +0000
Message-ID: <65894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65894
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
When I try to build Neovim with the `vim-terraform` plugin, neovim is started with a minimal configuration to generate the manifest of the remote plugins [here](https://github.com/NixOS/nixpkgs/blob/1c709e0e6c037961cea0b3206d1f850e2e1ad636/pkgs/applications/editors/neovim/wrapper.nix#L94-L118). Vim terraform recently [received a change](https://github.com/hashivim/vim-terraform/commit/657cf09ff3a53388cee2cfabdbe44512f9f60e4d) that's breaking because the event was not found.

**To Reproduce**
Steps to reproduce the behavior:
1. `nix-build -I nixpkgs=. -E 'with import <nixpkgs> {}; neovim.override { configure = { vam.pluginDictionaries = [ "vim-terraform" ]; }; }' --show-trace`

**Expected behavior**
NeoVim with the terraform plugin built

**Additional context**

error log
```
 λ  nix-build -I nixpkgs=. -E 'with import <nixpkgs> {}; neovim.override { configure = { vam.pluginDictionaries = [ "vim-terraform" ]; }; }' --show-trace
these derivations will be built:
  /nix/store/ychncgzlm68fvwvfrnw19fliy5p040dz-vimrc.drv
  /nix/store/hw2q66r2ngc21af2i5619pnfnw5jdmnp-neovim-0.3.7.drv
building '/nix/store/ychncgzlm68fvwvfrnw19fliy5p040dz-vimrc.drv'...
building '/nix/store/hw2q66r2ngc21af2i5619pnfnw5jdmnp-neovim-0.3.7.drv'...
Generating remote plugin manifest
Error detected while processing /nix/store/dkns06xxx69b9fzsxsk3505wpl7rky5l-vimplugin-vim-terraform-2019-06-20/share/vim-plugins/vim-terraform/ftdetect/terraform.vim:
line    2:
E216: No such group or event: filetypedetect BufRead,BufNewFile *.tf
remote/host: generated rplugin manifest: /nix/store/fnspsjif1dm824va81hbl3v3iy65krna-neovim-0.3.7/rplugin.vim
Generating rplugin.vim failed!
builder for '/nix/store/hw2q66r2ngc21af2i5619pnfnw5jdmnp-neovim-0.3.7.drv' failed with exit code 1
error: build of '/nix/store/hw2q66r2ngc21af2i5619pnfnw5jdmnp-neovim-0.3.7.drv' failed

```
Reversal patch confirming the cause
```diff
diff --git a/pkgs/misc/vim-plugins/overrides.nix b/pkgs/misc/vim-plugins/overrides.nix
index 5ee03077d71..500c1944c6b 100644
--- a/pkgs/misc/vim-plugins/overrides.nix
+++ b/pkgs/misc/vim-plugins/overrides.nix
@@ -42,6 +42,10 @@ self: super: {
     src = skim.vim;
   };
 
+  vim-terraform = super.vim-terraform.overrideAttrs(oa: {
+    patches = (oa.patches or []) ++ lib.singleton ./vim-terraform-remove-invalid-event.patch;
+  });
+
   LanguageClient-neovim = let
     version = "0.1.146";
     LanguageClient-neovim-src = fetchurl {
diff --git a/pkgs/misc/vim-plugins/vim-terraform-remove-invalid-event.patch b/pkgs/misc/vim-plugins/vim-terraform-remove-invalid-event.patch
new file mode 100644
index 00000000000..e45bb0ed554
--- /dev/null
+++ b/pkgs/misc/vim-plugins/vim-terraform-remove-invalid-event.patch
@@ -0,0 +1,18 @@
+commit 04621b386dbee77921c989156194f280445d45ce
+Author: Wael M. Nasreddine <wael.nasreddine@gmail.com>
+Date:   Sat Aug 3 19:32:13 2019 -0700
+
+    Revert "Remove Vim's default filetype detection for .tf files"
+    
+    This reverts commit 657cf09ff3a53388cee2cfabdbe44512f9f60e4d.
+
+diff --git a/ftdetect/terraform.vim b/ftdetect/terraform.vim
+index 5919422..467351e 100644
+--- a/ftdetect/terraform.vim
++++ b/ftdetect/terraform.vim
+@@ -1,5 +1,3 @@
+-" By default, Vim associates .tf files with TinyFugue - tell it not to.
+-autocmd! filetypedetect BufRead,BufNewFile *.tf
+ autocmd BufRead,BufNewFile *.tf set filetype=terraform
+ autocmd BufRead,BufNewFile *.tfvars set filetype=terraform
+ autocmd BufRead,BufNewFile *.tfstate set filetype=json
```
**Metadata**
Please run `nix run nixpkgs.nix-info -c nix-info -m` and paste the result.

 - system: `"x86_64-linux"`
 - host os: `Linux 5.1.11, NixOS, 19.09pre-git (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(root): `""`
 - channels(kalbasit): `"home-manager-18.09, nixpkgs-18.09.932.09195057114"`
 - channels(yl): `""`
 - nixpkgs: `/run/current-system/nixpkgs`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: 
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/65894
