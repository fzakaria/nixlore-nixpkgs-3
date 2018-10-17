From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] group the release info
Date: Wed, 17 Oct 2018 10:30:02 +0000
Message-ID: <48588.rc225868319@nixpkgs.nixlore.dev>
In-Reply-To: <48588.rc225830029@nixpkgs.nixlore.dev>
References: <48588@nixpkgs.nixlore.dev> <48588.rc225830029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48588#discussion_r225868319
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/trivial.nix b/lib/trivial.nix
> @@ -92,11 +92,16 @@ rec {
> [...]
>    version = release + versionSuffix;
>  
>    # The current nixpkgs version number as string.
> -  release = lib.strings.fileContents ../.version;
> +  release = release-info.release;
> +
> +  # The current nixpkgs version code name.
> +  codeName = release-info.codename;

In terms of data locality, the release and code name get updated at the same time so it's best to keep them together.

In terms of discoverability, `lib/trivial.nix` is a misc util library. I don't have a strong opinion where the information should be except that `lib/trivial.nix` doesn't seem like the right place. I can see myself running `cat release-info.nix` on a channel or checkout to quickly figure out where I stand.

In terms of parse-ability, Nix is not too hard to parse. JSON would be even easier but doesn't allow comments.
