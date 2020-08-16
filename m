From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] smartmontools: fix missing hostname in notifications
Date: Sun, 16 Aug 2020 18:41:36 +0000
Message-ID: <82817.rc471144840@nixpkgs.nixlore.dev>
In-Reply-To: <82817.rc471141407@nixpkgs.nixlore.dev>
References: <82817@nixpkgs.nixlore.dev> <82817.rc471141407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82817#discussion_r471144840
X-GitHub-Login: pacien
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

IIRC smartmontools wants `inetutils`, which has been added to the package directly through the `scriptpath` option.
