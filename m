From: "connor-grady" <connor-grady@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] unpackerr: 0.16.1 -> 1.1.1, nixos/unpackerr: configure via environment variables
Date: Thu, 31 Dec 2026 18:58:18 +0000
Message-ID: <581672.rc5111945535@nixpkgs.nixlore.dev>
In-Reply-To: <581672.rc5109986054@nixpkgs.nixlore.dev>
References: <581672@nixpkgs.nixlore.dev> <581672.rc5109986054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581672#discussion_r5111945535
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261231185818.qx1imUiJhd8n6Kk3suYetDYmXTcP_rE0aHrfPSrJaCg@z>

> diff --git a/nixos/modules/services/misc/unpackerr.nix b/nixos/modules/services/misc/unpackerr.nix
> @@ -1,102 +1,183 @@
> [...]
>      };
>    };
>  
>    config = mkIf cfg.enable {
> -    # Upstream service: https://github.com/Unpackerr/unpackerr/blob/main/init/systemd/unpackerr.service
>      systemd = {
> +      mounts =
> +        optional (cfg.dataDir != "/var/lib/unpackerr") {

It's already used in at least prowlarr and musivault. My understanding is that it is a replacement for the older `tmpfiles` pattern for custom state/data directories; I've definitely seen K900, mweinelt, and SuperSandro200 arguing for it a bunch of times (e.g. #408902, although the discussion is slightly more complicated there because prowlarr is a `DynamicUser` unit, hence #578186).

IMO `ReadWritePaths` are better for providing read/write access to a path that needs shared access between services, e.g. sharing a media directory between unpackerr + sonarr/radarr/etc. in this package's case. Automating that for users would require some sort of matching logic against the environment variables I don't really want to deal with though haha.

Here the `dataDir` and `logDir` should be private to the unpackerr service, so I think it's better to lean more into `StateDirectory`/`LogsDirectory` + bind mounts so that systemd manages the full lifecycle and ties it correctly to the service.

Having said all of that, I am now wonder if we should be doing any of this handling in the nixos module at all. Maybe I should just delete the `dataDir` and `logDir` options completely, and we should tell users to bind mount if they want a custom location?
