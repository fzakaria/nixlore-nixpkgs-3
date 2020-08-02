From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/iwd: add `networks` and `interfaces` option
Date: Sun, 02 Aug 2020 17:48:19 +0000
Message-ID: <75800.rc464104408@nixpkgs.nixlore.dev>
In-Reply-To: <75800.rc463917096@nixpkgs.nixlore.dev>
References: <75800@nixpkgs.nixlore.dev> <75800.rc463917096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75800#discussion_r464104408
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/iwd.nix b/nixos/modules/services/networking/iwd.nix
> @@ -4,16 +4,142 @@ with lib;
> [...]
> +  # https://iwd.wiki.kernel.org/networkconfigurationsettings
> +  predefinedNetworks = flip mapAttrs cfg.networks (name: cfg: {
> +    extension = determineType cfg;
> +
> +    # Cannot use the SSID here: the hex-encode is done at build-time, not eval time
> +    # and several special chars in a file name would break `writeText`.
> +    file = pkgs.writeText "ssid" (generators.toINI {} ({
> +      Settings.AutoConnect = cfg.autoConnect;

Well, I'm not sure whether we should do this: I check if a file in `/var/lib/iwd` is a store-path and if that's the case, IWD now refuses to modify/remove/whatever this network configuration. This wouldn't be possible anymore with runtime-construction and thus leading to eventual consistency as `iwd` can simply modify the network's configuration and therefore breaking the immutability-goal of NixOS.
