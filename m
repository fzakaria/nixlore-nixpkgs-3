From: "acairncross" <acairncross@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.phik: init at 0.9.8
Date: Thu, 17 Oct 2019 20:21:22 +0000
Message-ID: <71248.rc336207865@nixpkgs.nixlore.dev>
In-Reply-To: <71248.rc335748613@nixpkgs.nixlore.dev>
References: <71248@nixpkgs.nixlore.dev> <71248.rc335748613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71248#discussion_r336207865
X-GitHub-Login: acairncross
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/phik/default.nix b/pkgs/development/python-modules/phik/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +    nbconvert
> +    pytest-pylint
> +    numba
> +    pandas
> +    matplotlib
> +  ];
> +
> +  # specify unpackPhase here to fix error when trying to unpack wheel file

I get that error too if I simply remove your `unpackPhase` and `phases`, but if I also add `format = "wheel";` it builds fine. Could you double check? To be precise, `nix-build -A python3Packages.phik` succeeds when building from your most recent commit `d515038` with the following edit:

```
diff --git a/pkgs/development/python-modules/phik/default.nix b/pkgs/development/python-modules/phik/default.nix
index 0a457a6464b..eb30929fa8c 100644
--- a/pkgs/development/python-modules/phik/default.nix
+++ b/pkgs/development/python-modules/phik/default.nix
@@ -13,6 +13,7 @@
 buildPythonPackage rec {
   pname = "phik";
   version = "0.9.8";
+  format = "wheel";
 
   src = fetchPypi {
     inherit pname version;
@@ -31,14 +32,6 @@ buildPythonPackage rec {
     matplotlib
   ];
 
-  # specify unpackPhase here to fix error when trying to unpack wheel file
-  unpackPhase = ''
-    mkdir -p dist
-    cp "$src" "dist/$(stripHash "$src")"
-  '';
-
-  phases = [ "unpackPhase" "installPhase" ];
-
   meta = with lib; {
     description = "Phi_K is a new and practical correlation coefficient based on several refinements to Pearson’s hypothesis test of independence of two variables.";
     homepage = https://phik.readthedocs.io/en/latest/;
```
