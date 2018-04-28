From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [RDY] iproute: copy files in /etc
Date: Sat, 28 Apr 2018 00:32:09 +0000
Message-ID: <39536.c385125253@nixpkgs.nixlore.dev>
In-Reply-To: <39536@nixpkgs.nixlore.dev>
References: <39536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39536#issuecomment-385125253
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

yes it is a problem but i couldn't think of any better solution. in my case
restarting networkmanager should be enough to fix the rt_table file/the
routing tables (i update them through hm hooks).

Le ven. 27 avr. 2018 19:09, Jörg Thalheim <notifications@github.com> a
écrit :

> *@Mic92* commented on this pull request.
> ------------------------------
>
> In nixos/modules/system/activation/activation-script.nix
> <https://github.com/NixOS/nixpkgs/pull/39536#discussion_r184639227>:
>
> > @@ -119,6 +119,12 @@ in
>
>      system.activationScripts.stdio = ""; # obsolete
>
> +    system.activationScripts.iproute2 = ''
> +      cp -R ${pkgs.iproute}/etc/iproute2 /etc
>
> but does this not overwrite any modification done by the user?
>
> —
> You are receiving this because you authored the thread.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/39536#pullrequestreview-115877210>,
> or mute the thread
> <https://github.com/notifications/unsubscribe-auth/AA2FOrAZh1vfhjhfsRkT5GPMGfWNDNkjks5tsudPgaJpZM4Tk6yt>
> .
>
