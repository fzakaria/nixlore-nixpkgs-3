From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gitolite: customize .gitolite.rc declaratively
Date: Wed, 13 Sep 2017 16:58:23 +0000
Message-ID: <29295.rc138678837@nixpkgs.nixlore.dev>
In-Reply-To: <29295.patch.d6e496abe932@nixpkgs.nixlore.dev>
References: <29295@nixpkgs.nixlore.dev> <29295.patch.d6e496abe932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29295#discussion_r138678837
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gitolite.nix b/nixos/modules/services/misc/gitolite.nix
> @@ -71,7 +95,6 @@ in
>      systemd.services."gitolite-init" = {
>        description = "Gitolite initialization";
>        wantedBy    = [ "multi-user.target" ];
> -      unitConfig.RequiresMountsFor = cfg.dataDir;

Removing this line looks like a bad conflict resolution.
