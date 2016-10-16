From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] fetchdata and fetchmulti
Date: Sun, 16 Oct 2016 11:58:03 +0000
Message-ID: <19540.rc83550125@nixpkgs.nixlore.dev>
In-Reply-To: <19540.rc83410485@nixpkgs.nixlore.dev>
References: <19540@nixpkgs.nixlore.dev> <19540.rc83410485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19540#discussion_r83550125
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchdata/default.nix b/pkgs/build-support/fetchdata/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +#
> +# Which means that the attributes can now be imported
> +#
> +#    fetchdata (import ./source.nix);
> +#
> +# That's the whole point of this function.
> +#
> +{ fetcher ? "fetchurl", ... }@attrs:

Yeah, not very nice. Clearly the goal is to be able to write in "nixon", i.e. without function calls.
