From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services.openssh: add banner item
Date: Mon, 10 Aug 2020 17:16:12 +0000
Message-ID: <68887.rc468056837@nixpkgs.nixlore.dev>
In-Reply-To: <68887.patch.1835fc455bf1@nixpkgs.nixlore.dev>
References: <68887@nixpkgs.nixlore.dev> <68887.patch.1835fc455bf1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68887#discussion_r468056837
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/ssh/sshd.nix b/nixos/modules/services/networking/ssh/sshd.nix
> @@ -450,6 +458,10 @@ in
>        ''
>          UsePAM yes
>  
> +        Banner ${if (cfg.banner == null) then "none" else ''
> +          ${pkgs.writeText "ssh_banner" cfg.banner}
> +        ''}

```suggestion
        Banner ${if cfg.banner == null then "none" else pkgs.writeText "ssh_banner" cfg.banner}
```
