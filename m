From: "rvolosatovs" <rvolosatovs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtermkey: 0.20 -> 0.22
Date: Mon, 07 Oct 2019 10:23:45 +0000
Message-ID: <59570.c538938366@nixpkgs.nixlore.dev>
In-Reply-To: <59570@nixpkgs.nixlore.dev>
References: <59570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59570#issuecomment-538938366
X-GitHub-Login: rvolosatovs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It works fine for me on latest master(9906b88423c) with this diff:
```diff
diff --git a/pkgs/development/libraries/libtermkey/default.nix b/pkgs/development/libraries/libtermkey/default.nix
index 38a09218dd1..a30d3235411 100644
--- a/pkgs/development/libraries/libtermkey/default.nix
+++ b/pkgs/development/libraries/libtermkey/default.nix
@@ -3,11 +3,11 @@
 stdenv.mkDerivation rec {
   pname = "libtermkey";
 
-  version = "0.20";
+  version = "0.22";
 
   src = fetchzip {
     url = "http://www.leonerd.org.uk/code/libtermkey/libtermkey-${version}.tar.gz";
-    sha256 = "1i5a2zangq61ba1vdkag34ig5g4gzccldccdbcmqmk93saa6lkbx";
+    sha256 = "02dks6bj7n23lj005yq41azf95wh3hapmgc2lzyh12vigkjh67rg";
   };
 
   makeFlags = [ "PREFIX=$(out)" ]
```

Result of `nix run nixpkgs.neovim -c nvim --cmd ':checkhealth'`:
```
health#nvim#check
========================================================================
## Configuration
  - WARNING: Missing user config file: /home/rvolosatovs/.config/nvim/init.vim
    - ADVICE:
      - :help |init.vim|

## Performance
  - OK: Build type: Release

## Remote Plugins
  - OK: Up to date

## terminal
  - INFO: key_backspace (kbs) terminfo entry: key_backspace=\177
  - INFO: key_dc (kdch1) terminfo entry: key_dc=\E[3~
  - INFO: $COLORTERM='yes'

health#provider#check
========================================================================
## Clipboard (optional)
  - OK: Clipboard tool found: xclip

## Python 2 provider (optional)
  - INFO: Using: g:python_host_prog = "/nix/store/18pb0n028vjiwxknpj90pq2zrlmqfb55-neovim-0.4.2/bin/nvim-python"
  - INFO: Executable: /nix/store/18pb0n028vjiwxknpj90pq2zrlmqfb55-neovim-0.4.2/bin/nvim-python
  - INFO: Python version: 2.7.16
  - INFO: pynvim version: 0.3.2
  - OK: Latest pynvim is installed.

## Python 3 provider (optional)
  - INFO: Using: g:python3_host_prog = "/nix/store/18pb0n028vjiwxknpj90pq2zrlmqfb55-neovim-0.4.2/bin/nvim-python3"
  - INFO: Executable: /nix/store/18pb0n028vjiwxknpj90pq2zrlmqfb55-neovim-0.4.2/bin/nvim-python3
  - INFO: Python version: 3.7.4
  - INFO: pynvim version: 0.3.2
  - OK: Latest pynvim is installed.

## Ruby provider (optional)
  - INFO: Ruby: ruby 2.6.5p114 (2019-10-01) [x86_64-linux]
  - INFO: Host: /nix/store/18pb0n028vjiwxknpj90pq2zrlmqfb55-neovim-0.4.2/bin/nvim-ruby
  - OK: Latest "neovim" gem is installed: 0.8.0

## Node.js provider (optional)
  - INFO: Disabled. g:loaded_node_provider=1
```
