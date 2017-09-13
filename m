From: "pvgoran" <pvgoran@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gitolite: customize .gitolite.rc declaratively
Date: Wed, 13 Sep 2017 17:03:35 +0000
Message-ID: <29295.rc138680060@nixpkgs.nixlore.dev>
In-Reply-To: <29295.rc138678837@nixpkgs.nixlore.dev>
References: <29295@nixpkgs.nixlore.dev> <29295.rc138678837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29295#discussion_r138680060
X-GitHub-Login: pvgoran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gitolite.nix b/nixos/modules/services/misc/gitolite.nix
> @@ -71,7 +95,6 @@ in
>      systemd.services."gitolite-init" = {
>        description = "Gitolite initialization";
>        wantedBy    = [ "multi-user.target" ];
> -      unitConfig.RequiresMountsFor = cfg.dataDir;

Right. I didn't even notice it. :(
