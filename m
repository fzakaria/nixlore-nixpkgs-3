From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] roon-server: disable DynamicUser
Date: Sat, 10 Aug 2019 12:40:37 +0000
Message-ID: <66291.rc312701623@nixpkgs.nixlore.dev>
In-Reply-To: <66291.rc312637193@nixpkgs.nixlore.dev>
References: <66291@nixpkgs.nixlore.dev> <66291.rc312637193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66291#discussion_r312701623
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/roon-server.nix b/nixos/modules/services/audio/roon-server.nix
> @@ -33,9 +47,8 @@ in {
>        serviceConfig = {
>          ExecStart = "${pkgs.roon-server}/opt/start.sh";
>          LimitNOFILE = 8192;
> -        DynamicUser = true;
> -        SupplementaryGroups = "audio";
> -        StateDirectory = name;

Hm I see, that makes me worried that systemd doesn't handle `DynamicUser` -> normal user transitions at all..

I guess it's fine anyways for this service since it's so new and didn't reach stable yet
