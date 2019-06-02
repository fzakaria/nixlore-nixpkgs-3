From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] igprof: init at v5.9.16
Date: Sun, 02 Jun 2019 01:28:24 +0000
Message-ID: <62215.rc289623247@nixpkgs.nixlore.dev>
In-Reply-To: <62215.patch.d5e89b50b252@nixpkgs.nixlore.dev>
References: <62215@nixpkgs.nixlore.dev> <62215.patch.d5e89b50b252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62215#discussion_r289623247
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/igprof/default.nix b/pkgs/development/tools/misc/igprof/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner  = pname;
> +    repo   = pname;
> +    rev    = "v${version}";
> +    sha256 = "0glpl97d2231gp51n3y4qvf3y1l8xzafi1sgpwc305vwc2h4dl2x";
> +  };
> +
> +  nativeBuildInputs = [ cmake ];

When trying to build this (with the changed hash) I get the following error:

```
CMake Error: The following variables are used in this project, but they are set to NOTFOUND.
Please set them or make sure they are set and tested correctly in the CMake files:
UNWIND_INCLUDE_DIR
   used as include directory in directory /build/source
   used as include directory in directory /build/source
   used as include directory in directory /build/source
   used as include directory in directory /build/source
   used as include directory in directory /build/source
   used as include directory in directory /build/source
   used as include directory in directory /build/source
   used as include directory in directory /build/source
UNWIND_LIBRARY
    linked by target "igprof" in directory /build/source

-- Configuring incomplete, errors occurred!
See also "/build/source/build/CMakeFiles/CMakeOutput.log".
See also "/build/source/build/CMakeFiles/CMakeError.log".
builder for '/nix/store/5w2c4d5kn4c7camm5nbc43h23y9i5nlw-igprof-5.9.16.drv' failed with exit code 1
```
