From: "Phreedom" <Phreedom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome3 improvements
Date: Fri, 10 Jan 2014 14:26:21 +0000
Message-ID: <247.c32030984@nixpkgs.nixlore.dev>
In-Reply-To: <247@nixpkgs.nixlore.dev>
References: <247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/247#issuecomment-32030984
X-GitHub-Login: Phreedom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Friday, January 10, 2014 06:21:25 AM Domen Kožar wrote:

> @vcunat for schemas you don't need that. I'd do a setup hook that:
> - adds a fixup phase that copies schema from
>   `$out/share/glib-2.0/schemas/gschemas.compiled` to
>   `$out/share/glib2.0/schemas/${name}/gschemas.compiled` and wrapps all
>   executables with the env var to point there.
> 
> For icons/themes we might need to do run-time dependency on build-time
> packages that claim to provide icons or themes.
> 
> I'm happy to hear a better solution though :)

KDE :P

How about wrapping this in nixos instead of nixpkgs? or patching the lib 
responsible for schemas to also look into some env var for hints?
