From: "martinklepsch" <martinklepsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [password-store] not listed in darwin
Date: Mon, 17 Aug 2015 19:21:01 +0000
Message-ID: <9302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9302
X-GitHub-Login: martinklepsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tried to install password-store on OS X but without the following change it wasn't possible. I'm not sure if this is all that needs to be done or even if it's the right way. It's basically an adaptation of something @henrytill told me in IRC.

``` diff
diff --git a/pkgs/tools/security/pass/default.nix b/pkgs/tools/security/pass/default.nix
index 0480962..6b15b80 100644
--- a/pkgs/tools/security/pass/default.nix
+++ b/pkgs/tools/security/pass/default.nix
@@ -2,8 +2,7 @@
 , coreutils, gnused, getopt, pwgen, git, tree, gnupg, which
 , makeWrapper

-, xclip ? null, xdotool ? null, dmenu ? null
-, x11Support ? true
+, x11Support ? if stdenv.isDarwin then false else true, xclip, xdotool, dmenu
 }:

 assert x11Support -> xclip != null
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/9302
