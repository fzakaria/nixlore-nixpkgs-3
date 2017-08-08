From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: neovim: doesn't compile due to broken luajit/lpeg
Date: Tue, 08 Aug 2017 00:01:56 +0000
Message-ID: <14442.c320812661@nixpkgs.nixlore.dev>
In-Reply-To: <14442@nixpkgs.nixlore.dev>
References: <14442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14442#issuecomment-320812661
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've just had the same message, seems like the order was reversed afterwards in e0884e85cfc2634aeb2d7456f9e0cf6b7dc3b945

It works with
```
diff --git a/pkgs/applications/editors/neovim/default.nix b/pkgs/applications/editors/neovim/default.nix
index ca915b3..5c3597f 100644
--- a/pkgs/applications/editors/neovim/default.nix
+++ b/pkgs/applications/editors/neovim/default.nix
@@ -99,8 +99,8 @@ let
       ncurses
       neovimLibvterm
       unibilium
-      luajit
       luaPackages.lua
+      luajit
       gperf
     ] ++ optional withJemalloc jemalloc
       ++ lualibs;
```
but this is not a good patch. I believe the order doesn't matter, but lua libraries != luajit libraries so the package would need both, see https://github.com/neovim/neovim/issues/930

Technical details:

    System: (NixOS: nixos-version): 17.03.1596.8d9c8383f9 (Gorilla)
    Nix version: (run nix-env --version): nix-env (Nix) 1.11.11
    Nixpkgs version: (run nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion) 17.03.1596.8d9c8383f9
    Sandboxing enabled: (run grep build-use-sandbox /etc/nix/nix.conf) false
