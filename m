From: "joe-saronic" <joe-saronic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.{mcap,mcap-protobuf-support}: init
Date: Mon, 14 Dec 2026 20:40:46 +0000
Message-ID: <560364.rc4919895998@nixpkgs.nixlore.dev>
In-Reply-To: <560364.rc4917362878@nixpkgs.nixlore.dev>
References: <560364@nixpkgs.nixlore.dev> <560364.rc4917362878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560364#discussion_r4919895998
X-GitHub-Login: joe-saronic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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

updated the name to `mcap-tests`
