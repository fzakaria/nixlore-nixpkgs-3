From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] gixy: 0.1.21 -> 0.13.0; RFC: switch to maintained fork
Date: Sun, 27 Dec 2026 19:28:31 +0000
Message-ID: <471466.rc5068074136@nixpkgs.nixlore.dev>
In-Reply-To: <471466.patch.d6a6acfe087f@nixpkgs.nixlore.dev>
References: <471466@nixpkgs.nixlore.dev> <471466.patch.d6a6acfe087f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471466#discussion_r5068074136
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/video/frigate.nix b/nixos/modules/services/video/frigate.nix
> @@ -297,6 +297,11 @@ in
>    config = mkIf cfg.enable {
>      services.nginx = {
>        enable = true;
> +      checkConfig.skips = [
> +        # all headers are redefined in full, no option to define inherit
> +        # behavior for proxy_set_header exists
> +        "proxy_set_header_redefinition"
> +      ];

This clobbers the default value for `skips` in the nixos module, which I am pretty sure is not intentional. PTAL: https://github.com/NixOS/nixpkgs/pull/608178.
