From: "charles-dyfis-net" <charles-dyfis-net@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kdiff3: 1.7.x -> 1.8.1
Date: Sat, 18 May 2019 02:31:05 +0000
Message-ID: <61623.rc285325988@nixpkgs.nixlore.dev>
In-Reply-To: <61623.patch.c978bb04ddd7@nixpkgs.nixlore.dev>
References: <61623@nixpkgs.nixlore.dev> <61623.patch.c978bb04ddd7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61623#discussion_r285325988
X-GitHub-Login: charles-dyfis-net
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/kdiff3/default.nix b/pkgs/tools/text/kdiff3/default.nix
> @@ -1,35 +1,18 @@
> [...]
> +  src = fetchurl {
> +    url = "https://download.kde.org/stable/${pname}/${pname}-${version}.tar.xz";
> +    sha256 = "083pz5c1w7l9h4sb8zz8a763yph5sk3mxnhpdykz1rrggy9f8p54";
>    };
>  
> -  setSourceRoot = ''sourceRoot="$(echo */kdiff3/)"'';
> -
> -  patches = [

The steps needed to test whether this patch's functionality is included in the new release can be inferred by its source at https://gitlab.com/vcunat/kdiff3/commit/61061262161d90c015e8b53d5b3ba7df758d4bc0

Whereas the original patch just added stubs so kdiff3 wouldn't crash when given `--qall`/`--cs`/`--config`/`--confighelp`/`--L1`/`--L2`/`--L3`, the new one [is documented to actually support these options](https://github.com/KDE/kdiff3/blob/39d921959fe933007d79bb22b5409294420580f1/doc/en/index.docbook#L304-L317), confirming your conjecture that the patch is not only inapplicable but also unnecessary. :)
