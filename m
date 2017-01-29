From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] trezord: init at 1.2.0
Date: Sun, 29 Jan 2017 19:17:51 +0000
Message-ID: <22054.rc98360682@nixpkgs.nixlore.dev>
In-Reply-To: <22054.patch.4286beae9bcb@nixpkgs.nixlore.dev>
References: <22054@nixpkgs.nixlore.dev> <22054.patch.4286beae9bcb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22054#discussion_r98360682
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/trezord.nix b/nixos/modules/services/hardware/trezord.nix
> @@ -0,0 +1,57 @@
> [...]
> +      serviceConfig = {
> +        Type = "simple";
> +        ExecStart = "${pkgs.trezord}/bin/trezord -f";
> +        User = "trezord";
> +      };
> +    };
> +
> +    users.extraUsers = singleton {

Can also be written
```
users.users.trezord = {
  group = "trezord";
  description = /* ... */;
};
```
When name is `null`, it is taken from the attrset key.
