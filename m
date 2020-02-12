From: "Gabriella439" <Gabriella439@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add Nixpkgs support for Dhall
Date: Wed, 12 Feb 2020 15:13:18 +0000
Message-ID: <79900.rc378313877@nixpkgs.nixlore.dev>
In-Reply-To: <79900.rc378304161@nixpkgs.nixlore.dev>
References: <79900@nixpkgs.nixlore.dev> <79900.rc378304161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79900#discussion_r378313877
X-GitHub-Login: Gabriella439
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/dhall-modules/Prelude.nix b/pkgs/development/dhall-modules/Prelude.nix
> @@ -0,0 +1,77 @@
> [...]
> +          }
> +      );
> +
> +in
> +  lib.mapAttrs makePrelude {
> +    # Prelude versions older than 7.0.0 use old-style union literals, which are
> +    # no longer supported by the latest version of the standard
> +    "7.0.0" = {

@Mic92: Not really.  I just added as many as possible because it was easy to do.  I can remove them if desired
