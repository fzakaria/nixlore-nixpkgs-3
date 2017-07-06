From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Child Bash shells misbehave
Date: Thu, 06 Jul 2017 04:57:33 +0000
Message-ID: <27126.c313295155@nixpkgs.nixlore.dev>
In-Reply-To: <27126@nixpkgs.nixlore.dev>
References: <27126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27126#issuecomment-313295155
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That makes a lot of sense, thanks!

On Thu, Jul 6, 2017 at 12:08 AM, David Grayson <notifications@github.com>
wrote:

> OK, I figured it out. The bash derivation from nixpkgs does not have
> readline support. That seems silly to me, but I suppose it speeds most
> builds up by a small amount. There is a bashInteractive package you can
> use if you want readline support.
>
> By default, the nix-shell command will run whatever bash executable it
> finds on its PATH. I'm not sure exactly how it builds this PATH, but it
> tends to use your host system's path as one of the components, so it tends
> to find your /usr/bin/bash. It also uses the PATH from your derivation,
> so if you naively put the nixpkgs bash on your PATH, like I did then
> nix-shell will use it and you get the bad behavior I was seeing.
>
> So when you run bash or nix-shell inside a nix-shell, you get
> non-interactive Bash.
>
> The shell used by nix-shell can be overridden with the NIX_BUILD_SHELL
> environment variable.
>
> —
> You are receiving this because you commented.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/issues/27126#issuecomment-313289789>,
> or mute the thread
> <https://github.com/notifications/unsubscribe-auth/AAAKP0syw0NY7i3VPv24lDEbniMCRO8nks5sLF2lgaJpZM4ONszp>
> .
>
