From: "georgyo" <georgyo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] NTPSec
Date: Wed, 26 Jun 2019 22:29:47 +0000
Message-ID: <63821.rc297892075@nixpkgs.nixlore.dev>
In-Reply-To: <63821.rc297866899@nixpkgs.nixlore.dev>
References: <63821@nixpkgs.nixlore.dev> <63821.rc297866899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63821#discussion_r297892075
X-GitHub-Login: georgyo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/ntpd.nix b/nixos/modules/services/networking/ntpd.nix
> @@ -98,14 +116,21 @@ in
>    config = mkIf config.services.ntp.enable {
>  
>      # Make tools such as ntpq available in the system path.
> -    environment.systemPackages = [ pkgs.ntp ];
> +    environment.systemPackages = [ config.services.ntp.package ];

Good idea!
