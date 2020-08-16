From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] smartmontools: fix missing hostname in notifications
Date: Sun, 16 Aug 2020 18:05:42 +0000
Message-ID: <82817.rc471141407@nixpkgs.nixlore.dev>
In-Reply-To: <82817.patch.ea37c9caa1a0@nixpkgs.nixlore.dev>
References: <82817@nixpkgs.nixlore.dev> <82817.patch.ea37c9caa1a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82817#discussion_r471141407
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/smartd.nix b/nixos/modules/services/monitoring/smartd.nix
> @@ -239,11 +239,7 @@ in
>  
>      systemd.services.smartd = {
>        description = "S.M.A.R.T. Daemon";
> -
>        wantedBy = [ "multi-user.target" ];
> -
> -      path = [ pkgs.nettools ]; # for hostname and dnsdomanname calls in smartd

Is nettools no longer necessary?
