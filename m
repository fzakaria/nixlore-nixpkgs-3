From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] neofetch: init at 2.0.2
Date: Sun, 22 Jan 2017 20:32:56 +0000
Message-ID: <22036.rc97232865@nixpkgs.nixlore.dev>
In-Reply-To: <22036.patch.add9f1df6f18@nixpkgs.nixlore.dev>
References: <22036@nixpkgs.nixlore.dev> <22036.patch.add9f1df6f18@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22036#discussion_r97232865
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/neofetch/default.nix b/pkgs/tools/misc/neofetch/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +
> +  makeFlags = [
> +    "DESTDIR=$(out)"
> +    "PREFIX="
> +  ];
> +
> +  meta = {

there a small error in your package:

```diff
diff --git a/pkgs/tools/misc/neofetch/default.nix b/pkgs/tools/misc/neofetch/default.nix
index 01c79a7e4d..0e992f49c7 100644
--- a/pkgs/tools/misc/neofetch/default.nix
+++ b/pkgs/tools/misc/neofetch/default.nix
@@ -23,11 +23,11 @@ stdenv.mkDerivation rec {
     "PREFIX="
   ];

-  meta = {
+  meta = with stdenv.lib; {
     description = "A fast, highly customizable system info script";
     homepage = https://github.com/dylanaraps/neofetch;
-    license = stdenv.lib.licenses.mit;
-    platforms = stdenv.lib.platforms.all;
+    license = licenses.mit;
+    platforms = platforms.all;
     maintainers = with maintainers; [ alibabzo ];
   };
 }
```
