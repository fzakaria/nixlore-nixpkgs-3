From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/printers: declarative configuration
Date: Mon, 05 Aug 2019 21:27:58 +0000
Message-ID: <55510.rc310799488@nixpkgs.nixlore.dev>
In-Reply-To: <55510.rc287606970@nixpkgs.nixlore.dev>
References: <55510@nixpkgs.nixlore.dev> <55510.rc287606970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55510#discussion_r310799488
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/printers.nix b/nixos/modules/hardware/printers.nix
> @@ -0,0 +1,111 @@
> [...]
> +              type = types.str;
> +              example = [
> +                "ipp://printserver.local/printers/BrotherHL_Workroom"
> +                "usb://HP/DESKJET%20940C?serial=CN16E6C364BH"
> +              ];
> +              description = ''
> +                How to reach the printer.
> +                <literal>lpinfo -v</literal> shows a list of supported device URIs and schemes.

couldn't you check like?
```
nix run -f channel:nixos-unstable  cups
lpinfo -v
```
