From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add mpdscribble service
Date: Mon, 04 Sep 2017 13:05:41 +0000
Message-ID: <23660.rc136818336@nixpkgs.nixlore.dev>
In-Reply-To: <23660.rc114114295@nixpkgs.nixlore.dev>
References: <23660@nixpkgs.nixlore.dev> <23660.rc114114295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23660#discussion_r136818336
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/mpdscribble.nix b/nixos/modules/services/misc/mpdscribble.nix
> @@ -0,0 +1,288 @@
> [...]
> +  };
> +
> +
> +  ###### implementation
> +
> +  config = mkIf cfg.enable {
> +      systemd.services.mpdscribble = {
> +        after                   = [ "mpd.service", "network.target" ];

ah, sure.
