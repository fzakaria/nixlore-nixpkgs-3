From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] minc2_simple: init at unstable-2019-11-12
Date: Sat, 26 Oct 2019 18:48:21 +0000
Message-ID: <72038.rc339311303@nixpkgs.nixlore.dev>
In-Reply-To: <72038.patch.a85f8a00199f@nixpkgs.nixlore.dev>
References: <72038@nixpkgs.nixlore.dev> <72038.patch.a85f8a00199f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72038#discussion_r339311303
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/minc2-simple/default.nix b/pkgs/development/python-modules/minc2-simple/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +    rev    = "e04414eb74052d8a6f9fb4bedda7f0894e86ac82";
> +    sha256 = "1miy942ibbcikg0k45d7342ags2gpr29rvhvspwxqgv2jnpcwg05";
> +  };
> +
> +  checkInputs = [ pytest minc_tools mni_autoreg ];
> +  buildInputs = [ cffi six numpy scipy hdf5 libminc minc2_simple ];
> +
> +  preConfigure = "cd python";

```suggestion
  sourceRoot = "source/python";
```
