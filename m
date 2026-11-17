From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.checkedDerivation: init
Date: Tue, 17 Nov 2026 13:46:28 +0000
Message-ID: <533770.rc4600425698@nixpkgs.nixlore.dev>
In-Reply-To: <533770.patch.4d5935f2c3c2@nixpkgs.nixlore.dev>
References: <533770@nixpkgs.nixlore.dev> <533770.patch.4d5935f2c3c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533770#discussion_r4600425698
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261117134628.4ZhHsksN0ufOfh07ujgv_NRt6rIcZMc2-Ko-TljfGnM@z>

> diff --git a/lib/customisation.nix b/lib/customisation.nix
> @@ -377,10 +377,104 @@ rec {
> [...]
> +              map (name: {
> +                inherit name;
> +                value = mkOutput name;
> +              }) outputs
> +            )
> +        )
> +        // passthru
> +        // {

Very glad to see this change vs. `lib.extendDerivation`. The way that passthru could override some attrs is really unexpected. Is this the total set of attrs that `passthru` shouldn't override? My sense is that we could and should add more to this, possibly with `intersectAttrs` on passthru and static list.
