From: "jokogr" <jokogr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SDDM recently broke loging in i3
Date: Wed, 28 Dec 2016 20:30:27 +0000
Message-ID: <21353.c269536128@nixpkgs.nixlore.dev>
In-Reply-To: <21353@nixpkgs.nixlore.dev>
References: <21353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21353#issuecomment-269536128
X-GitHub-Login: jokogr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Zimmi48 I have managed to reproduce your issue and it appears that no sessions work with SDDM at all.

As a workaround, you could create a `~/.xsession` file where you put `exec i3`.

In my system, it appears that `/nix/store/cajai5ysa23jdxc10nma7s22r1k9sn6p-xsession /nix/store/cajai5ysa23jdxc10nma7s22r1k9sn6p-xsession 'none + i3'` is trying to be executed, which is wrong. It is strange to me that other display managers don't have an issue with that. But anyway, even if I set `SessionCommand` in `/etc/sddm.conf` to `/run/current-system/sw/bin/sh`, it is not working.

If anyone has a suggestion, please hop in.
