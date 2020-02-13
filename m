From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GPG error: No pinentry
Date: Thu, 13 Feb 2020 13:51:42 +0000
Message-ID: <72597.c585763520@nixpkgs.nixlore.dev>
In-Reply-To: <72597@nixpkgs.nixlore.dev>
References: <72597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72597#issuecomment-585763520
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It appears that when GNUPGHOME environment variable is set (for example when I want to use ~/.local/share/gnupg instead of it polluting my home directory) the socket path also changes, so the one registered by systemd will not be used.

Yes! It took me an unreasonable amount of time to figure out what the problem was. All this time I never actually used the user service because the first `gpg` call would:

- look for the gpg-agent
- not find sockets in $GNUPGHOME
- start a new gpg-agent

I'm still not sure which change in nixpkgs made this instance of gpg-agent not find the pinentry program.

Anyway, It's not a big deal for me because I'm already using rewritefs in my home but it's quite annoying otherwise. Do you think this should be reported upstream?
