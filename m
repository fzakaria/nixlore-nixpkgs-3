From: "reanimus" <reanimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] roon-server: disable DynamicUser
Date: Sat, 10 Aug 2019 05:24:37 +0000
Message-ID: <66291.rc312691105@nixpkgs.nixlore.dev>
In-Reply-To: <66291.rc312637193@nixpkgs.nixlore.dev>
References: <66291@nixpkgs.nixlore.dev> <66291.rc312637193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66291#discussion_r312691105
X-GitHub-Login: reanimus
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

I removed it initially because it threw an error with it when I tested before. After some more troubleshooting, I think it's because I left the directory structure the same as when it was dynamic user based. In this configuration, the actual directory lives under `/var/lib/private` and the path `/var/lib/roon-server` is a symlink to the `roon-server` subdirectory in private. Moving it into the actual place fixed the error on launch.
