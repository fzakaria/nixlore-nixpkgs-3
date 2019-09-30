From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services.openssh: add banner item
Date: Mon, 30 Sep 2019 03:52:06 +0000
Message-ID: <68887.rc329400867@nixpkgs.nixlore.dev>
In-Reply-To: <68887.rc329064094@nixpkgs.nixlore.dev>
References: <68887@nixpkgs.nixlore.dev> <68887.rc329064094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68887#discussion_r329400867
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/ssh/sshd.nix b/nixos/modules/services/networking/ssh/sshd.nix
> @@ -228,6 +228,14 @@ in
>          '';
>        };
>  
> +      banner = mkOption {
> +        type = types.lines;
> +        default = "";

Looking at sshd_config: ```
       Banner The contents of the specified file are sent to the remote user before authentication is allowed.  If the argument is none then no banner is displayed.  By default, no banner
              is displayed.
```
So I would say we should instead always write "Banner" to the configuration and just default it to "none" instead ?
