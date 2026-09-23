From: "gaelj" <gaelj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opengym: init at 1.4.7, nixos/opengym: init
Date: Wed, 23 Sep 2026 19:07:28 +0000
Message-ID: <566279.rc4086233654@nixpkgs.nixlore.dev>
In-Reply-To: <566279.patch.a4f4432c12aa@nixpkgs.nixlore.dev>
References: <566279@nixpkgs.nixlore.dev> <566279.patch.a4f4432c12aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566279#discussion_r4086233654
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260923190728.RQfRHQMzEciDMMNQXLXKOXcu5pE4A_HmYhimgGBOjeA@z>

> diff --git a/pkgs/by-name/op/opengym/package.nix b/pkgs/by-name/op/opengym/package.nix
> @@ -0,0 +1,105 @@
> [...]
> +      inherit (finalAttrs) version;
> +
> +      __structuredAttrs = true;
> +
> +      src = fetchFromGitHub {
> +        owner = "hasaneyldrm";
> +        repo = "exercises-dataset";
> +        rev = "master";

master is a moving target. Use tag instead of rev and set it to `v${finalAttrs.version}`instead, also below
