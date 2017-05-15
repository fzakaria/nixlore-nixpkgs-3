From: "therealpxc" <therealpxc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fish: fix environment clobbering and improve initialization
Date: Mon, 15 May 2017 20:34:01 +0000
Message-ID: <24314.c301596471@nixpkgs.nixlore.dev>
In-Reply-To: <24314@nixpkgs.nixlore.dev>
References: <24314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24314#issuecomment-301596471
X-GitHub-Login: therealpxc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Excellent! I believe this will break Fish for nix-shell again unless we add
a simple provision to prevent clobbering the environment on every shell
init. We can do this in a similar way to how it is done in the Fish module
for NixOS. I believe @seanparsons is working on this as we speak.

On Mon, May 15, 2017, 1:30 PM Michele Guerini Rocco <
notifications@github.com> wrote:

> diff --git a/pkgs/shells/fish/default.nix b/pkgs/shells/fish/default.nix
> index 32b7694ba3..35a548eaac 100644
> --- a/pkgs/shells/fish/default.nix
> +++ b/pkgs/shells/fish/default.nix
> @@ -46,8 +46,7 @@ let
>
>    fishPreInitHooks = ''
>      # source nixos environment if we're a login shell
> -    builtin status --is-login
> -    and test -f /etc/fish/nixos-env-preinit.fish
> +    test -f /etc/fish/nixos-env-preinit.fish
>      and source /etc/fish/nixos-env-preinit.fish
>
>      test -n "$NIX_PROFILES"
>
> This apparently fix the problem with mosh.
>
> —
> You are receiving this because you were mentioned.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/24314#issuecomment-301595349>, or mute
> the thread
> <https://github.com/notifications/unsubscribe-auth/ADCJbmB8lMcZe6Z_-FH6uJxB01gNCFVRks5r6LXMgaJpZM4MpDCu>
> .
>
