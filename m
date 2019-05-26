From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/printers: declarative configuration
Date: Sun, 26 May 2019 17:14:57 +0000
Message-ID: <55510.rc287606970@nixpkgs.nixlore.dev>
In-Reply-To: <55510.patch.18a5d23b55d0@nixpkgs.nixlore.dev>
References: <55510@nixpkgs.nixlore.dev> <55510.patch.18a5d23b55d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55510#discussion_r287606970
X-GitHub-Login: infinisil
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

I assume `lpinfo -v` can be used to figure out these URI's? In any case, in current master, `lpinfo -v` gives me an error:
```
$ lpinfo -v
lpinfo: Bad file descriptor
```
