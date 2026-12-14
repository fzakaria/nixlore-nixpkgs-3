From: "benmccann" <benmccann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.{mcap,mcap-protobuf-support}: init
Date: Mon, 14 Dec 2026 17:35:45 +0000
Message-ID: <560364.rc4917362878@nixpkgs.nixlore.dev>
In-Reply-To: <560364.patch.bd1f182e4e2e@nixpkgs.nixlore.dev>
References: <560364@nixpkgs.nixlore.dev> <560364.patch.bd1f182e4e2e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560364#discussion_r4917362878
X-GitHub-Login: benmccann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261214173545.l9iw_UBR1vnjiVtk-SablgLLcmLmY8VA6sruOzBH5Qk@z>

> diff --git a/pkgs/development/python-modules/mcap/default.nix b/pkgs/development/python-modules/mcap/default.nix
> @@ -0,0 +1,75 @@
> [...]
> +  ];
> +
> +  pythonImportsCheck = [ "mcap" ];
> +
> +  passthru.tests = {
> +    # the whole suite, with the fixtures placed where the tests expect them
> +    # relative to their monorepo home at python/mcap/tests
> +    full = finalAttrs.finalPackage.overrideAttrs (old: {

 passthru.tests.full builds with the same name as the package (python3.14-mcap-1.4.0), which makes nixpkgs-review output confusing. Give it a distinct name.
