From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Remove networking.hostConf option
Date: Sun, 24 Nov 2019 12:48:32 +0000
Message-ID: <74032.rc349921832@nixpkgs.nixlore.dev>
In-Reply-To: <74032.patch.918c2ca01aab@nixpkgs.nixlore.dev>
References: <74032@nixpkgs.nixlore.dev> <74032.patch.918c2ca01aab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74032#discussion_r349921832
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/networking.nix b/nixos/modules/config/networking.nix
> @@ -41,19 +41,6 @@ in
>        '';
>      };
>  
> -    networking.hostConf = lib.mkOption {
> -      type = types.lines;
> -      default = "multi on";

Shouldn't we add an `/etc/host.conf` with this value by default?
