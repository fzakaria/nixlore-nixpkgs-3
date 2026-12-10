From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nfpm: fix reproducibility
Date: Thu, 10 Dec 2026 10:51:15 +0000
Message-ID: <600270.rc4871127859@nixpkgs.nixlore.dev>
In-Reply-To: <600270.patch.39b15452163d@nixpkgs.nixlore.dev>
References: <600270@nixpkgs.nixlore.dev> <600270.patch.39b15452163d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600270#discussion_r4871127859
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261210105115.wItwTgKspCbYAObDBwD0k6_Bq52_D_EMSDyeZBu5PDA@z>

> diff --git a/pkgs/by-name/nf/nfpm/package.nix b/pkgs/by-name/nf/nfpm/package.nix
> @@ -18,7 +18,14 @@ buildGoModule (finalAttrs: {
> [...]
> +  vendorHash = "sha256-U0G/P+1+cY3GEUXr+LoXQRSv6vVrAH/xE0oOI5GMsCU=";
> +
> +  overrideModAttrs = {
> +    postBuild = ''
> +      substituteInPlace vendor/github.com/muesli/mango/mango.go \
> +        --replace-fail "time.Now()" "time.Date(1970, 1, 1, 0, 0, 0, 0, time.UTC)"
> +    '';
> +  };

While this works, it doesn't honor `$SOURCE_DATE_EPOCH`, which stdenv already exports. See https://reproducible-builds.org/specs/source-date-epoch/.

There are open upstream PRs doing exactly this: muesli/mango#28 and muesli/mango#31. Could you backport one of them instead
