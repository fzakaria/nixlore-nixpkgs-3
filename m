From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/networking: fix setting MAC Address and MTU in networkd, fix tests
Date: Mon, 13 Apr 2020 20:00:19 +0000
Message-ID: <85170.rc407686525@nixpkgs.nixlore.dev>
In-Reply-To: <85170.rc407654035@nixpkgs.nixlore.dev>
References: <85170@nixpkgs.nixlore.dev> <85170.rc407654035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85170#discussion_r407686525
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/network-interfaces.nix b/nixos/modules/tasks/network-interfaces.nix
> @@ -1031,6 +1031,11 @@ in
>          message = ''
>            Temporary addresses are only needed when IPv6 is enabled.
>          '';
> +      })) ++ (forEach interfaces (i: {
> +        assertion = (!i.virtual) || i.virtualType != "tun" || i.macAddress == null;

But that wouldn't be the same - setting a mac adress for "tap" interfaces is perfectly fine.

I changed it to
```
assertion = (i.virtual && i.virtualType == "tun") -> i.macAddress == null;
```
