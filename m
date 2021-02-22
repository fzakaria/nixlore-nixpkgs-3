From: "Pacman99" <Pacman99@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/loolwsd: init - LibreOffice/Collabora Online
Date: Mon, 22 Feb 2021 19:48:21 +0000
Message-ID: <77383.c783628873@nixpkgs.nixlore.dev>
In-Reply-To: <77383@nixpkgs.nixlore.dev>
References: <77383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77383#issuecomment-783628873
X-GitHub-Login: Pacman99
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is this possibly a race condition and your nix-daemon is restarting as well?
>
> To clarify - are you running a script from ExecStart manually or does it work when you start the service with systemctl start?

Both, it happens after a `nixos-rebuild switch` and when I run `systemctl start loolwsd`. And yeah, I ran the script from ExecStartPre manually and thats when it worked. Which is an ok workaround since it only has to be run on libreoffice updates, but its not optimal.

>Thanks for looking into this @Pacman99! I've rebased this to make it easier and running a build to test it. I'll address your suggestions or you can submit a PR to lool branch of our fork if you wish.

Thanks to both of you for working on this module! Yeah I can probably submit a PR soon to add the features I mentioned.
