From: "pmiddend" <pmiddend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xow: init at 0.2
Date: Wed, 25 Dec 2019 09:20:51 +0000
Message-ID: <76185.rc361287046@nixpkgs.nixlore.dev>
In-Reply-To: <76185.rc361231305@nixpkgs.nixlore.dev>
References: <76185@nixpkgs.nixlore.dev> <76185.rc361231305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76185#discussion_r361287046
X-GitHub-Login: pmiddend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/xow.nix b/nixos/modules/services/hardware/xow.nix
> @@ -0,0 +1,29 @@
> [...]
> +    environment.systemPackages = [ pkgs.xow ];
> +
> +    systemd.services.xow = {
> +      wantedBy = [ "multi-user.target" ];
> +      description = "Xbox One Wireless Dongle Driver";
> +      serviceConfig = {
> +        ExecStart = ''
> +          ${pkgs.xow}/bin/xow

I naively tried just adding `DynamicUser`, which failed. The program seems to want to `open("/dev/uinput", ...)` which is owned by root. I've contacted the author, see 

https://github.com/medusalix/xow/issues/13

I'm not sure how to fix this myself.
