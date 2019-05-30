From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_wireguard:_restart_on_failure\nAs_a_oneshot_ser?= =?utf-8?q?vice,_if_the_startup_f=E2=80=A6?=
Date: Thu, 30 May 2019 12:57:47 +0000
Message-ID: <61971.rc288978767@nixpkgs.nixlore.dev>
In-Reply-To: <61971.patch.1bff53cb8408@nixpkgs.nixlore.dev>
References: <61971@nixpkgs.nixlore.dev> <61971.patch.1bff53cb8408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61971#discussion_r288978767
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/wireguard.nix b/nixos/modules/services/networking/wireguard.nix
> @@ -245,7 +245,9 @@ let
>          path = with pkgs; [ kmod iproute wireguard-tools ];
>  
>          serviceConfig = {
> -          Type = "oneshot";
> +          Type = "simple";
> +          Restart = "on-failure";
> +          RestartSec = "5s";

I think there was a restart limit in systemd or something, which could lead to the service not being restarted infinite.
