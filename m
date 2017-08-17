From: "ocharles" <ocharles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot Install google-chrome (404).
Date: Thu, 17 Aug 2017 17:21:31 +0000
Message-ID: <25880.c323138599@nixpkgs.nixlore.dev>
In-Reply-To: <25880@nixpkgs.nixlore.dev>
References: <25880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25880#issuecomment-323138599
X-GitHub-Login: ocharles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While that works, we really need to get this into stable.

On Wed, Aug 16, 2017 at 7:15 PM, Matan Shenhav <notifications@github.com>
wrote:

> @ocharles <https://github.com/ocharles> - you can port it yourself. I
> have the following in my configuration.nix:
>
> nixpkgs.config =
> {
>     # Allow proprietary packages
>     allowUnfree = true;
>
>     # Create an alias for the unstable channel
>     packageOverrides = pkgs:
>     {
>         unstable = import <nixos-unstable>
>             {
>                 config = config.nixpkgs.config;
>             };
>     };
> };
>
> Which allows you to switch particular packages to the unstable channel:
>
> environment =
> {
>     systemPackages =
>         with pkgs;
>         [
>             ddate
>             devilspie2
>             evince
>             unstable.google-chrome
>             ...
>             zsh
>     ];
> };
>
> —
> You are receiving this because you were mentioned.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/issues/25880#issuecomment-322855573>,
> or mute the thread
> <https://github.com/notifications/unsubscribe-auth/AABRjlk1TpX8Q7WcplCiTfRpy4YVUDo2ks5sYzHRgaJpZM4NeqKB>
> .
>
