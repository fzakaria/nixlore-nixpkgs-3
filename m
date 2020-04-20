From: "ArdaXi" <ArdaXi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/jitsi-meet: init
Date: Mon, 20 Apr 2020 10:01:25 +0000
Message-ID: <82920.rc411251731@nixpkgs.nixlore.dev>
In-Reply-To: <82920.rc411199816@nixpkgs.nixlore.dev>
References: <82920@nixpkgs.nixlore.dev> <82920.rc411199816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82920#discussion_r411251731
X-GitHub-Login: ArdaXi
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

I opened an issue about this: jitsi/jitsi-meet#5590 with no response so far. It seems to me like this is because the file is included wholesale using server-side includes.
