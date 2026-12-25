From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/gnupg: cannot use ssh keys in rsync because it unsets DISPLAY before calling ssh breaking gpg tty update
Date: Fri, 25 Dec 2026 12:20:48 +0000
Message-ID: <410226.c8065911929@nixpkgs.nixlore.dev>
In-Reply-To: <410226@nixpkgs.nixlore.dev>
References: <410226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/410226#issuecomment-8065911929
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can reproduce the underlying failure with `pinentry-qt` 1.3.2 and rsync 3.5.2.

The problem appears to be in [pinentry-qt's graphical session detection](https://github.com/gpg/pinentry/blob/pinentry-1.3.2/qt/main.cpp#L386-L405), which considers `XDG_SESSION_TYPE=x11` sufficient to start the graphical frontend even when `DISPLAY` is unavailable.

Related reports:
- [Debian #1129944](https://bugs.debian.org/1129944)
- [GnuPG T8156](https://dev.gnupg.org/T8156)

Not a nixpkgs issue
