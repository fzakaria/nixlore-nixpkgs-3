From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] connman: 1.37 -> 1.38
Date: Sun, 29 Mar 2020 08:35:51 +0000
Message-ID: <83473.rc399765288@nixpkgs.nixlore.dev>
In-Reply-To: <83473.rc399716177@nixpkgs.nixlore.dev>
References: <83473@nixpkgs.nixlore.dev> <83473.rc399716177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83473#discussion_r399765288
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/connman.nix b/nixos/modules/services/networking/connman.nix
> @@ -89,11 +96,13 @@ in {
>        assertion = !config.networking.useDHCP;
>        message = "You can not use services.connman with networking.useDHCP";
>      }{
> +      # TODO: connman seemingly can be used along network manager and
> +      # connmanFull supports this - so this should be worked out somehow
>        assertion = !config.networking.networkmanager.enable;
>        message = "You can not use services.connman with networking.networkmanager";
>      }];

@worldofpeace it's just that I personally never have used or tried to use network manager at all. It'll take me quiet an effort to write a good bug report so I think it'd be proper to wait for someone else to want that feature. Hopefully he'll encounter this comment indicating at least someone was aware of this..
