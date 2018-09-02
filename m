From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/activation: Identifies the snippet that failed
Date: Sun, 02 Sep 2018 18:27:09 +0000
Message-ID: <44526.c417949663@nixpkgs.nixlore.dev>
In-Reply-To: <44526@nixpkgs.nixlore.dev>
References: <44526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44526#issuecomment-417949663
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have amended the description...

What wat previously in the description was a small request for comments:

* * *

This, though feels a bit barren. It would be nice if there was some other mechanisms allowing to match the start of the output to the specific snippet, and not only the failure state.

For that, I had something like what follows in mind, though it causes a very verbose output (which, too, follows).

```diff
diff --git a/nixos/modules/system/activation/activation-script.nix b/nixos/modules/system/activation/activation-script.nix
index 1058b212b7a..d632b20e930 100644
--- a/nixos/modules/system/activation/activation-script.nix
+++ b/nixos/modules/system/activation/activation-script.nix
@@ -8,6 +8,7 @@ let
   addAttributeName = mapAttrs (a: v: v // {
     text = ''
       #### Activation script snippet ${a}:
+      printf " -> '%s'\n" "${a}"
       _localstatus=0
       ${v.text}

```

```
@santaslittlehelper .../nixos/nixpkgs $ time sudo nixos-rebuild switch --build-host samuel@duffman.local
building Nix...
warning: you did not specify '--add-root'; the result might be removed by the garbage collector
building the system configuration...
warning: you did not specify '--add-root'; the result might be removed by the garbage collector
warning: you did not specify '--add-root'; the result might be removed by the garbage collector
updating GRUB 2 menu...
activating the configuration...
 -> 'stdio'
 -> 'binsh'
 -> 'domain'
 -> 'users'
 -> 'groups'
 -> 'etc'
setting up /etc...
 -> 'hostname'
 -> 'specialfs'
 -> 'modprobe'
 -> 'nix'
 -> 'polkit'
 -> 'var'
 -> 'resolvconf'
 -> 'setup-opengl'
 -> 'systemd'
 -> 'udevd'
 -> 'udisks2'
 -> 'upower'
 -> 'usrbinenv'
 -> 'wrappers'
setting up tmpfiles
```

Suggestions welcome.
