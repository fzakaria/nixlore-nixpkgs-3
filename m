From: "kamilchm" <kamilchm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Developing golang in nix. Advise needed
Date: Mon, 11 Dec 2017 21:11:25 +0000
Message-ID: <13670.c350859484@nixpkgs.nixlore.dev>
In-Reply-To: <13670@nixpkgs.nixlore.dev>
References: <13670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13670#issuecomment-350859484
X-GitHub-Login: kamilchm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did you try to make a simple change like?
```
diff --git a/pkgs/development/go-modules/generic/default.nix b/pkgs/development/go-modules/generic/default.nix
index 0d70113727c..b42445ffcde 100644
--- a/pkgs/development/go-modules/generic/default.nix
+++ b/pkgs/development/go-modules/generic/default.nix
@@ -203,6 +203,8 @@ go.stdenv.mkDerivation (
      ln -s "${dep.src}" "$d/src/${dep.goPackagePath}"
   ''
   ) goPath) + ''
+    mkdir -p "$d/src/$(dirname "${goPackagePath}")"
+    ln -s "$src" "$d/src/${goPackagePath}"
     export GOPATH=${lib.concatStringsSep ":" ( ["$d"] ++ ["$GOPATH"] ++ ["$PWD"] ++ extraSrcPaths)}
   '';
```

I'm not sure if it won't brake something else.
