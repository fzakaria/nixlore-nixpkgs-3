From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] sourcehut: init
Date: Wed, 23 Jan 2019 15:13:18 +0000
Message-ID: <54425.rc250235573@nixpkgs.nixlore.dev>
In-Reply-To: <54425@nixpkgs.nixlore.dev>
References: <54425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54425#discussion_r250235573
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/sr-ht/core.nix b/pkgs/applications/version-management/sr-ht/core.nix
> @@ -0,0 +1,75 @@
> [...]
> +  PKGVER = version;
> +
> +  preBuild = ''
> +    cp -r ${node_modules} srht/node_modules
> +  '';
> +
> +  # No actual? tests but seems like it needs this anyway
> +  preCheck = let

I have no clue what's going on here but the `checkPhase` succeeds now so that's good?
