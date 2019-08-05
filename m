From: "florianjacob" <florianjacob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/printers: declarative configuration
Date: Mon, 05 Aug 2019 20:02:24 +0000
Message-ID: <55510.rc310768792@nixpkgs.nixlore.dev>
In-Reply-To: <55510.rc287606970@nixpkgs.nixlore.dev>
References: <55510@nixpkgs.nixlore.dev> <55510.rc287606970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55510#discussion_r310768792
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

Unsure about this, on 19.03 with a running cups, this just prints
```
lpinfo -v
network beh
network http
network ipps
network ipp
network lpd
network https
network socket
network smb
```
don't have master available to test though.
