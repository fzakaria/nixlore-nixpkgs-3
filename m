From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] solr: 4.10.3 -> 7.5.0, refactor service to reflect major changes in version bump
Date: Sat, 27 Oct 2018 22:27:37 +0000
Message-ID: <49283.rc228728378@nixpkgs.nixlore.dev>
In-Reply-To: <49283.patch.1b725def23dc@nixpkgs.nixlore.dev>
References: <49283@nixpkgs.nixlore.dev> <49283.patch.1b725def23dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49283#discussion_r228728378
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/search/solr.nix b/nixos/modules/services/search/solr.nix
> @@ -6,142 +6,107 @@ let
> [...]
> -      ] ++ cfg.extraJavaOptions;
> +    environment.systemPackages = [ cfg.package ];
> +
> +    systemd.services.solr = {
> +      after = [ "network.target" "remote-fs.target" "nss-lookup.target" "systemd-journald-dev-log.socket" ];
> +      wantedBy = [ "multi-user.target" ];
> +
> +      environment.SOLR_HOME = "${cfg.stateDir}/data";

nitpick: Why not write it like:
```nix
environment = {
   SOLR_HOME = "…";
   SLOR_PORT = …;
};

```
