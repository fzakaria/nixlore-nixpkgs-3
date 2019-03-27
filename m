From: "Semptic" <Semptic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: Add suspend-then-hibernate
Date: Wed, 27 Mar 2019 08:16:54 +0000
Message-ID: <58404.rc269444780@nixpkgs.nixlore.dev>
In-Reply-To: <58404.rc269354306@nixpkgs.nixlore.dev>
References: <58404@nixpkgs.nixlore.dev> <58404.rc269354306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58404#discussion_r269444780
X-GitHub-Login: Semptic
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

I don't know if we really need this. As I understand [the docs](suspend-then-hibernate) you must call `systemctl suspend-then-hibernate` explicitly to get the hibernation. Suspend will still just supend and never got to hibernate.
