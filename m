From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Prodigal: init at 2.6.3
Date: Fri, 19 Apr 2019 03:07:16 +0000
Message-ID: <59834.rc276891910@nixpkgs.nixlore.dev>
In-Reply-To: <59834.patch.3fc55eec0525@nixpkgs.nixlore.dev>
References: <59834@nixpkgs.nixlore.dev> <59834.patch.3fc55eec0525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59834#discussion_r276891910
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/prodigal/default.nix b/pkgs/applications/science/biology/prodigal/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  src = fetchFromGitHub {
> +    repo = "Prodigal";
> +    owner = "hyattpd";
> +    rev = "v${version}";
> +    sha256 = "1fs1hqk83qjbjhrvhw6ni75zakx5ki1ayy3v6wwkn3xvahc9hi5s";
> +  };
> +
> +  installPhase = ''

This can be replaced with `makeFlags`:
```diff
diff --git c/pkgs/applications/science/biology/prodigal/default.nix i/pkgs/applications/science/biology/prodigal/default.nix
index 214a386e750..d5ae402879a 100644
--- c/pkgs/applications/science/biology/prodigal/default.nix
+++ i/pkgs/applications/science/biology/prodigal/default.nix
@@ -12,11 +12,8 @@ stdenv.mkDerivation rec {
     sha256 = "1fs1hqk83qjbjhrvhw6ni75zakx5ki1ayy3v6wwkn3xvahc9hi5s";
   };
 
-  installPhase = ''
-    mkdir -p $out/bin
-    cp prodigal $out/bin
-  '';
-  
+  makeFlags = [ "CC=cc" "INSTALLDIR=$(out)/bin" ];
+
   meta = with stdenv.lib; {
     description = "Fast, reliable protein-coding gene prediction for prokaryotic genomes";
     homepage = https://github.com/hyattpd/Prodigal;
```
