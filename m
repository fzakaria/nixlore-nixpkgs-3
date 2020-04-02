From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] pythonPackages.deeplabcut: init at 2.1.6
Date: Thu, 02 Apr 2020 00:51:59 +0000
Message-ID: <61253.rc401992722@nixpkgs.nixlore.dev>
In-Reply-To: <61253.patch.12c781be3ea5@nixpkgs.nixlore.dev>
References: <61253@nixpkgs.nixlore.dev> <61253.patch.12c781be3ea5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61253#discussion_r401992722
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/intel-openmp/default.nix b/pkgs/development/python-modules/intel-openmp/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  propagatedBuildInputs = [
> +    numpy
> +  ];
> +
> +  meta = {
> +    homepage = "https://software.intel.com/en-us/articles/empowering-science-with-high-performance-python";
> +    description = "Intel OpenMP Runtime Library";
> +    platforms = ["x86_64-linux" "i686-linux" "armv7l-linux" "aarch64-linux"];

This doesn't make sense if you only fetch manylinux1_x86_64 wheel.
```suggestion
    platforms = [ "x86_64-linux" ];
```
see e.g. https://github.com/NixOS/nixpkgs/blob/006da38a3b5dfcdf410ad3a7ebfba638ff81d43b/pkgs/development/python-modules/dotnetcore2/default.nix
