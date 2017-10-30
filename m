From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] joker: init at 0.8.6
Date: Mon, 30 Oct 2017 00:36:04 +0000
Message-ID: <30942.rc147601719@nixpkgs.nixlore.dev>
In-Reply-To: <30942.patch.a167ea6875ed@nixpkgs.nixlore.dev>
References: <30942@nixpkgs.nixlore.dev> <30942.patch.a167ea6875ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30942#discussion_r147601719
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/joker/default.nix b/pkgs/development/interpreters/joker/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  name = "joker-${version}";
> +  version = "0.8.5";
> +  rev = "5318e469184a12ccc011d33d2d32b01d74254765";
> +
> +  goPackagePath = "github.com/candid82/joker";
> +
> +  src = fetchFromGitHub {
> +    inherit rev;

Prefer git tag: `rev = "v${version}"`
