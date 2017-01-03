From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add networkd notify
Date: Tue, 03 Jan 2017 09:39:17 +0000
Message-ID: <21593.rc94377803@nixpkgs.nixlore.dev>
In-Reply-To: <21593.rc94353365@nixpkgs.nixlore.dev>
References: <21593@nixpkgs.nixlore.dev> <21593.rc94353365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21593#discussion_r94377803
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/networkd-notify.nix b/nixos/modules/services/desktops/networkd-notify.nix
> @@ -0,0 +1,43 @@
> [...]
> +
> +  config = mkIf config.services.networkd-notify.enable {
> +
> +    environment.systemPackages = [ pkgs.networkd-notify ];
> +
> +    systemd.services.networkd-notify = {
> +      description = "networkd desktop notification";
> +      wantedBy    = [ "multi-user.target" ];

Yes, but I don't know how to do it :-)
