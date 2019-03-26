From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: Add suspend-then-hibernate
Date: Tue, 26 Mar 2019 23:24:37 +0000
Message-ID: <58404.rc269354306@nixpkgs.nixlore.dev>
In-Reply-To: <58404.patch.3cd3c26c201b@nixpkgs.nixlore.dev>
References: <58404@nixpkgs.nixlore.dev> <58404.patch.3cd3c26c201b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58404#discussion_r269354306
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
> @@ -673,6 +675,28 @@ in
>        '';
>      };
>  
> +    services.sleep.hibernateDelaySec = mkOption {
> +      default = 3600;
> +      type = types.int;

```suggestion
      type = with types; nullOr int;
```
and `default = null`, and appropriate config to NOT enable hibernate when `hibernateDelaySec == null` . It is a bad idea to enable suspend-then-hibernate for all, because not everyone has enough swap to manage hibernate.
