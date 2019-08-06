From: "florianjacob" <florianjacob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/printers: declarative configuration
Date: Tue, 06 Aug 2019 07:17:08 +0000
Message-ID: <55510.rc310912524@nixpkgs.nixlore.dev>
In-Reply-To: <55510.rc287606970@nixpkgs.nixlore.dev>
References: <55510@nixpkgs.nixlore.dev> <55510.rc287606970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55510#discussion_r310912524
X-GitHub-Login: florianjacob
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

Did not know you could select another channel like that, thank you. I could confirm that combining the unstable `lpinfo` with stable cups service works.

The problem is the `Bad file descriptor` means that the `lpinfo` client can't communicate with the cups service, which probably means the service has some issues, then. It might just be though that @Infinisil 's cups service was just not running. (And in any way, this issue would be unrelated to this PR.)
