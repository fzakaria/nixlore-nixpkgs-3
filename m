From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/33] BundlerEnv, now with groups and paths
Date: Tue, 27 Jun 2017 14:57:16 +0000
Message-ID: <25980.rc124299521@nixpkgs.nixlore.dev>
In-Reply-To: <25980.patch.0641253ae66d@nixpkgs.nixlore.dev>
References: <25980@nixpkgs.nixlore.dev> <25980.patch.0641253ae66d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25980#discussion_r124299521
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ruby-modules/bundled-common/default.nix b/pkgs/development/ruby-modules/bundled-common/default.nix
> @@ -0,0 +1,142 @@
> [...]
> +  envPaths = lib.attrValues gems ++ lib.optional (!hasBundler) bundler;
> +
> +  basicEnv = buildEnv {
> +    inherit ignoreCollisions;
> +
> +    name = if name == null then pname else name;
> +
> +    #name = pname;

leftover
