From: "devhell" <devhell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Document how to enable serial console tty
Date: Tue, 07 Jul 2020 13:07:35 +0000
Message-ID: <84105.c654844464@nixpkgs.nixlore.dev>
In-Reply-To: <84105@nixpkgs.nixlore.dev>
References: <84105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84105#issuecomment-654844464
X-GitHub-Login: devhell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@flokli, the first time I set `boot.kernelParams` nothing was spawned, then I added `systemd.service."serial-getty@ttys0"` and getty was spawned as I would have expected using `boot.kernelParams`. However, after removing `systemd.service."serial-getty@ttys0"`, rebuilding and rebooting, the getty was still being spawned, so I'm not sure why it wasn't doing it the first time around before I added `systemd.service."serial-getty@ttys0"`.
