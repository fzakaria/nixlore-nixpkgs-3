From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/networking: fix setting MAC Address and MTU in networkd, fix tests
Date: Mon, 13 Apr 2020 18:59:00 +0000
Message-ID: <85170.rc407654035@nixpkgs.nixlore.dev>
In-Reply-To: <85170.patch.532528190bdd@nixpkgs.nixlore.dev>
References: <85170@nixpkgs.nixlore.dev> <85170.patch.532528190bdd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85170#discussion_r407654035
X-GitHub-Login: rnhmjoj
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

```suggestion
        assertion = (i.virtual || i.virtualType == "tun") -> i.macAddress == null;
```
I think this way is easier to read.
