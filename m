From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/jitsi-meet: init
Date: Mon, 20 Apr 2020 08:42:12 +0000
Message-ID: <82920.rc411199816@nixpkgs.nixlore.dev>
In-Reply-To: <82920.patch.8e8a3d7e12fa@nixpkgs.nixlore.dev>
References: <82920@nixpkgs.nixlore.dev> <82920.patch.8e8a3d7e12fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82920#discussion_r411199816
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/jitsi-meet.nix b/nixos/modules/services/web-apps/jitsi-meet.nix
> @@ -0,0 +1,503 @@
> [...]
> +
> +let
> +  cfg = config.services.jitsi-meet;
> +  attrsToArgs = a: concatStringsSep " " (mapAttrsToList (k: v: "${k}=${toString v}") a);
> +
> +  # The configuration files are JS of format "var <<string>> = <<JSON>>;". In order to
> +  # override only some settings, we need to extract the JSON, use jq to merge it with
> +  # the config provided by user, and then reconstruct the file.

Has there any discussion with upstream about why this is javascript, and not a "proper" configuration file format, like json, yaml or toml, or HOCON - which they use in other parts?
