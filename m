From: "lukeadams" <lukeadams@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] [NixOS] Fix + update `hardware.parallels` config option
Date: Mon, 02 Oct 2017 15:20:37 +0000
Message-ID: <27513.rc142169709@nixpkgs.nixlore.dev>
In-Reply-To: <27513.rc142077775@nixpkgs.nixlore.dev>
References: <27513@nixpkgs.nixlore.dev> <27513.rc142077775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27513#discussion_r142169709
X-GitHub-Login: lukeadams
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/parallels-guest.nix b/nixos/modules/virtualisation/parallels-guest.nix
> @@ -89,5 +89,58 @@ in
> [...]
> +    };
> +  
> +    systemd.user.services = {
> +      prlcc = {
> +        description = "Parallels Control Center";
> +        wantedBy = [ "graphical-session.target" ];
> +        serviceConfig = {
> +          ExecStart = "${prl-tools}/bin/prlcc";

Above comment:
>I don't recall seeing prldhd in prl-12, but there was prldnd. I'm not sure if they have the same functionality?

I haven't looked at this in a while since I just needed it to work on my system at the time; if I have a chance this weekend I'll get more information for you.
