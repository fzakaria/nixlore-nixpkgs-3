From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/iwd: add `networks` and `interfaces` option
Date: Sun, 02 Aug 2020 20:39:22 +0000
Message-ID: <75800.rc464121155@nixpkgs.nixlore.dev>
In-Reply-To: <75800.rc463917096@nixpkgs.nixlore.dev>
References: <75800@nixpkgs.nixlore.dev> <75800.rc463917096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75800#discussion_r464121155
X-GitHub-Login: infinisil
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

It's still possible to do this, which imo is even nicer since it doesn't rely on checking for Nix store symlinks: Write the list of files that were deployed declaratively to `/var/lib/iwd/.declarative-nixos-networks` after linking them. Then in the next `preStart`, remove all the files given in that list first.
