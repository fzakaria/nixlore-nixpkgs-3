From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] osrm service: init
Date: Tue, 05 Dec 2017 13:45:50 +0000
Message-ID: <32261.rc154948154@nixpkgs.nixlore.dev>
In-Reply-To: <32261.rc154801287@nixpkgs.nixlore.dev>
References: <32261@nixpkgs.nixlore.dev> <32261.rc154801287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32261#discussion_r154948154
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/osrm.nix b/nixos/modules/services/misc/osrm.nix
> @@ -0,0 +1,85 @@
> [...]
> +    systemd.services.osrm = {
> +      description = "OSRM service";
> +      after = [ "network.target" ];
> +      wantedBy = [ "multi-user.target" ];
> +
> +      serviceConfig = {
> +        User = config.users.extraUsers.osrm.name;
> +        Group = config.users.extraGroups.osrm.name;

I don't really know how to test that, but I removed that line.
