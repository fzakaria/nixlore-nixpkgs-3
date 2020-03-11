From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] folding@home: 6.02 -> 7.5.1
Date: Wed, 11 Mar 2020 22:53:41 +0000
Message-ID: <82192.rc391315484@nixpkgs.nixlore.dev>
In-Reply-To: <82192.patch.583bbf643d72@nixpkgs.nixlore.dev>
References: <82192@nixpkgs.nixlore.dev> <82192.patch.583bbf643d72@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82192#discussion_r391315484
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/misc/foldingathome/client.nix b/pkgs/applications/science/misc/foldingathome/client.nix
> @@ -0,0 +1,62 @@
> [...]
> +, fetchurl
> +, gcc-unwrapped
> +, ocl-icd
> +, zlib
> +, extraPkgs ? []
> +}:
> +let
> +  majMin = "7.5";

```suggestion
  majMin = stdenv.lib.version.majorMinor version;
```
