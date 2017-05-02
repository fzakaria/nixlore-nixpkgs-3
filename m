From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python: pip collision
Date: Tue, 02 May 2017 05:09:57 +0000
Message-ID: <19327.c298498723@nixpkgs.nixlore.dev>
In-Reply-To: <19327@nixpkgs.nixlore.dev>
References: <19327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19327#issuecomment-298498723
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please read the Python section in the Nixpkgs manual. Do not nix-env
install individual packages. You would get import errors and collisions as
you've just encountered.
http://nixos.org/nixpkgs/manual/#python

On Tue, May 2, 2017 at 3:39 AM, Neil Vyas <notifications@github.com> wrote:

> it's worth noting that running inside nix-shell works just fine and I can
> use python27Packages, the nixpkgs attribute:
>
> dotfiles* new-nix-config nix-shell -p python -p python27Packages.pip                                                                                                                                                                                                                                                                                                    (1)
>
> [nix-shell:~/dotfiles]$ pip
>
> Usage:
>   pip <command> [options]
>
>  <options follow>
>
> [nix-shell:~/dotfiles]$
>
> —
> You are receiving this because you modified the open/close state.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/issues/19327#issuecomment-298476517>,
> or mute the thread
> <https://github.com/notifications/unsubscribe-auth/ACB876vynunL0UVILPCaC5ZfinBaCzfBks5r1ok2gaJpZM4KQ_YD>
> .
>
