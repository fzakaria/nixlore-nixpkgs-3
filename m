From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] fetchdata and fetchmulti
Date: Sun, 16 Oct 2016 13:05:02 +0000
Message-ID: <19540.rc83551034@nixpkgs.nixlore.dev>
In-Reply-To: <19540.rc83410485@nixpkgs.nixlore.dev>
References: <19540@nixpkgs.nixlore.dev> <19540.rc83410485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19540#discussion_r83551034
X-GitHub-Login: zimbatm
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

Would it be more compelling if I replaced it with a `type` attribute such that `type = "git"` would map to the `fetchgit` fetcher and so on?
