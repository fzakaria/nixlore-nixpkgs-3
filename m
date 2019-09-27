From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services.openssh: add banner item
Date: Fri, 27 Sep 2019 13:15:41 +0000
Message-ID: <68887.rc329065797@nixpkgs.nixlore.dev>
In-Reply-To: <68887.patch.1835fc455bf1@nixpkgs.nixlore.dev>
References: <68887@nixpkgs.nixlore.dev> <68887.patch.1835fc455bf1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68887#discussion_r329065797
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/ssh/sshd.nix b/nixos/modules/services/networking/ssh/sshd.nix
> @@ -450,6 +458,10 @@ in
>        ''
>          UsePAM yes
>  
> +        ${optionalString (cfg.banner != "") ''
> +          Banner ${pkgs.writeText "ssh_banner" cfg.banner}

Oh how I wish I could put structural `settings` options everywhere as described in NixOS/rfcs#42. I think it's not a problem here because openssh handles multiple assignments gracefully, but if it didn't this could break for people who set `Banner` in `extraConfig` themselves as described in https://github.com/NixOS/rfcs/pull/42#issuecomment-523137258
