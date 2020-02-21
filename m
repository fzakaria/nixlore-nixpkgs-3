From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sycl-info: init at unstable-2019-11-19
Date: Fri, 21 Feb 2020 04:59:37 +0000
Message-ID: <73723.rc382398086@nixpkgs.nixlore.dev>
In-Reply-To: <73723.patch.8a79688e8efb@nixpkgs.nixlore.dev>
References: <73723@nixpkgs.nixlore.dev> <73723.patch.8a79688e8efb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73723#discussion_r382398086
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/sycl-info/default.nix b/pkgs/development/libraries/sycl-info/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +
> +  enableParallelBuilding = true;
> +
> +  cmakeFlags = [
> +    "-DBUILD_TESTING=ON"
> +    "-DBUILD_DOCS=ON"
> +    "-DBUILD_SHARED_LIBS=ON"
> +    "-DLYRA_INCLUDE_DIRS=${lyra}/include"

future proof against multi-output change in the future:
```suggestion
    "-DLYRA_INCLUDE_DIRS=${lib.getDev lyra}/include"
```
