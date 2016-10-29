From: "manpages" <manpages@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: binutils conflicts with itself (due to .dev output)
Date: Sat, 29 Oct 2016 22:54:25 +0000
Message-ID: <18839.c257120805@nixpkgs.nixlore.dev>
In-Reply-To: <18839@nixpkgs.nixlore.dev>
References: <18839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18839#issuecomment-257120805
X-GitHub-Login: manpages
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll just throw it in, in case it's not obvious for someone — a nasty workaround is to put some symlinks into your `~/.local/bin` directory. On my machine, the following command does it:

```
cd ~/.local/bin
for x in /nix/store/dxmcix1wv08fad29nmwh07y3hjply7y3-binutils-2.27-dev/bin/*; do ln -s $x $(basename $x); done
```
