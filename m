From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cartes: init at 3-unstable-2026-12-15
Date: Tue, 15 Dec 2026 20:07:13 +0000
Message-ID: <602816.rc4935997546@nixpkgs.nixlore.dev>
In-Reply-To: <602816.rc4935813151@nixpkgs.nixlore.dev>
References: <602816@nixpkgs.nixlore.dev> <602816.rc4935813151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602816#discussion_r4935997546
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261215200713.LoKUr36kW1HzqiMYixU6cLQQXdzibe7e4_ZqSlzDJko@z>

> diff --git a/pkgs/by-name/ca/cartes/osmand-icons/default.nix b/pkgs/by-name/ca/cartes/osmand-icons/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +in
> +
> +stdenvNoCC.mkDerivation {
> +  name = "cartes-osmand-icons";
> +  __structuredAttrs = true;
> +  strictDeps = true;
> +
> +  src = fetchFromGitea {

They're [pretty much equivalent](https://github.com/NixOS/nixpkgs/blob/74c0a847f19c5ee611ef607db2bb680692362861/pkgs/build-support/fetchcodeberg/default.nix#L6). This said, weren't there issues with the codeberg/gitea fetcher? do you think it would be better to switch to `fetchgit`?
