From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] trezord: init at 1.2.0
Date: Sun, 29 Jan 2017 19:18:53 +0000
Message-ID: <22054.rc98360702@nixpkgs.nixlore.dev>
In-Reply-To: <22054.patch.4286beae9bcb@nixpkgs.nixlore.dev>
References: <22054@nixpkgs.nixlore.dev> <22054.patch.4286beae9bcb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22054#discussion_r98360702
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/trezord.nix b/nixos/modules/services/hardware/trezord.nix
> @@ -0,0 +1,57 @@
> [...]
> +
> +    users.extraUsers = singleton {
> +      name = "trezord";
> +      group = "trezord";
> +      description = "Trezor bridge daemon user";
> +    };
> +
> +    users.extraGroups = singleton {

Can also be written
```nix
let # for syntax hl
users.groups.trezord = {};
```
