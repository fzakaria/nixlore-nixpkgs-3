From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/etesync-dav: init module
Date: Sat, 28 Mar 2020 12:15:33 +0000
Message-ID: <83479.rc399655756@nixpkgs.nixlore.dev>
In-Reply-To: <83479.patch.58058515a348@nixpkgs.nixlore.dev>
References: <83479@nixpkgs.nixlore.dev> <83479.patch.58058515a348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83479#discussion_r399655756
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/etesync-dav.nix b/nixos/modules/services/misc/etesync-dav.nix
> @@ -0,0 +1,69 @@
> [...]
> +let
> +  cfg = config.services.etesync-dav;
> +in
> +  {
> +    options.services.etesync-dav = {
> +      enable = mkEnableOption "etesync-dav";
> +
> +      package = mkOption {

It looks like we only have 1 variant of this package. I think this option might not provide that much value.
