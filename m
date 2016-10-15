From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: deprecation, warnRenamed, release constants
Date: Sat, 15 Oct 2016 14:12:04 +0000
Message-ID: <19315.rc83532950@nixpkgs.nixlore.dev>
In-Reply-To: <19315.rc83530040@nixpkgs.nixlore.dev>
References: <19315@nixpkgs.nixlore.dev> <19315.rc83530040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19315#discussion_r83532950
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/releases.nix b/lib/releases.nix
> @@ -0,0 +1,22 @@
> [...]
> +
> +  # formatting releases
> +  asString = {
> +    name
> +  , releaseDate
> +  }: "${name} (release date ${releaseDate})";
> +
> +  next = nixos-17-first;

not 17.03)? If it's 17.03, there is no deprecation period for users of stable channels.

When you update your stable channel you are expected to read the changelog and fix any evaluation errors that arise in one swoop. At least for renames it gives a nice evaluation error and will be documented in the changelog.
