From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] z: init at 1.11
Date: Thu, 03 May 2018 18:15:33 +0000
Message-ID: <39930.rc185892581@nixpkgs.nixlore.dev>
In-Reply-To: <39930@nixpkgs.nixlore.dev>
References: <39930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39930#discussion_r185892581
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/z/default.nix b/pkgs/tools/z/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  };
> +
> +  buildPhase = " "; # do nothing
> +  installPhase = ''
> +    install -Dm 644 z.sh $out/share/z.sh
> +    gzip z.1
> +    install -Dm 644 z.1.gz $out/share/man/man1/z.1.gz
> +  '';

I think this can be written as:

```diff
diff --git a/pkgs/tools/z/default.nix b/pkgs/tools/z/default.nix
index ed5fea65916..97f7ff812b4 100644
--- a/pkgs/tools/z/default.nix
+++ b/pkgs/tools/z/default.nix
@@ -11,11 +11,11 @@ stdenv.mkDerivation rec {
     sha256 = "13zbgkj6y0qhvn5jpkrqbd4jjxjr789k228iwma5hjfh1nx7ghyb";
   };
 
-  buildPhase = " "; # do nothing
+  phases = [ "unpackPhase" "installPhase" ];
+
   installPhase = ''
     install -Dm 644 z.sh $out/share/z.sh
-    gzip z.1
-    install -Dm 644 z.1.gz $out/share/man/man1/z.1.gz
+    install -Dm 644 z.1 $out/share/man/man1/z.1
   '';
 
   meta = {
```
