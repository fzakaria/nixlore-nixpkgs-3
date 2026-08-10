From: "gaelj" <gaelj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hbkit: init at 0.5.4
Date: Mon, 10 Aug 2026 06:09:22 +0000
Message-ID: <550225.rc3747030963@nixpkgs.nixlore.dev>
In-Reply-To: <550225.patch.c951484e902b@nixpkgs.nixlore.dev>
References: <550225@nixpkgs.nixlore.dev> <550225.patch.c951484e902b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550225#discussion_r3747030963
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260810060922.B-2GicBbzjoXZbXEs2GsjjEK932eTCY52IxPhs2lLwk@z>

> diff --git a/pkgs/by-name/hb/hbkit/package.nix b/pkgs/by-name/hb/hbkit/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +  stdenv,
> +  python3Packages,
> +  fetchPypi,
> +  lz4,
> +  makeWrapper,
> +}:
> +
> +python3Packages.buildPythonApplication rec {

rec pattern is outdated, please use finalAttrs pattern instead
