From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xsv: Add darwin.Security as dependency on MacOS
Date: Tue, 20 Nov 2018 23:12:16 +0000
Message-ID: <50836.rc235203610@nixpkgs.nixlore.dev>
In-Reply-To: <50836.patch.fcac08f56532@nixpkgs.nixlore.dev>
References: <50836@nixpkgs.nixlore.dev> <50836.patch.fcac08f56532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50836#discussion_r235203610
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/xsv/default.nix b/pkgs/tools/text/xsv/default.nix
> @@ -13,6 +13,8 @@ rustPlatform.buildRustPackage rec {
>  
>    cargoSha256 = "1qk5wkjm3d4dz5fldlq7rjlm602v0l04hxrbar2j6vhcz9w2r4n6";
>  
> +  buildInputs = stdenv.lib.optional stdenv.isDarwin pkgs.darwin.Security;

It's preferred to pass frameworks in all-packages.nix instead of referencing nested attributes directly. See https://github.com/NixOS/nixpkgs/commit/f4927a34e764be81fbf76ec54f5d656f3c64dff1 for an example.
