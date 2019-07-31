From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.datatable: fix darwin build
Date: Wed, 31 Jul 2019 16:40:33 +0000
Message-ID: <65613.rc309321660@nixpkgs.nixlore.dev>
In-Reply-To: <65613.patch.ffcc95acbcf0@nixpkgs.nixlore.dev>
References: <65613@nixpkgs.nixlore.dev> <65613.patch.ffcc95acbcf0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65613#discussion_r309321660
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/datatable/default.nix b/pkgs/development/python-modules/datatable/default.nix
> @@ -17,10 +21,27 @@ buildPythonPackage rec {
> [...]
> +  patches = [
> +    # Disable the compiler monkey patching, and remove the task that's copying
> +    # the native dependencies to the build directory.
> +    ./remove-compiler-monkeypatch_disable-native-relocation.patch
> +  ] ++ lib.optionals stdenv.isDarwin [
> +    # Replace the library auto-detection with hardcoded paths. These paths are
> +    # then replaced by the following postPatch.
> +    ./hardcode-library-paths.patch

You can actually do
```
(substituteAll {
  src = ./hardcode-library-paths.patch;
  libomp_dylib = "${lib.getLib openmp}/lib/libomp.dylib";
})
```

in patches which I feel works much cleaner
