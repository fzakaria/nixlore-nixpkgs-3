From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] thelounge: init at 3.0.1
Date: Thu, 13 Dec 2018 21:51:14 +0000
Message-ID: <51947.rc241574455@nixpkgs.nixlore.dev>
In-Reply-To: <51947.patch.37a2f058ed7e@nixpkgs.nixlore.dev>
References: <51947@nixpkgs.nixlore.dev> <51947.patch.37a2f058ed7e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51947#discussion_r241574455
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/thelounge.nix b/nixos/modules/services/networking/thelounge.nix
> @@ -0,0 +1,85 @@
> [...]
> +  );
> +in {
> +  options.services.thelounge = {
> +    enable = mkEnableOption "The Lounge web IRC client";
> +
> +    home = mkOption {
> +      type = types.path;
> +      default = "/var/lib/thelounge";

I don't think there is a strong need for this to be configurable.
This can be manged using systemd's  `StateDirectory=` that take also care of changing the permission on service startup.
