From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't run second Xorg session: Error compiling keymap (server-1)
Date: Fri, 24 Jun 2016 11:02:03 +0000
Message-ID: <16472.c228317616@nixpkgs.nixlore.dev>
In-Reply-To: <16472@nixpkgs.nixlore.dev>
References: <16472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16472#issuecomment-228317616
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The keyboard-compiling part is easy to fix, you just need
```
export XKB_BINDIR="$(nix-build '<nixpkgs>' --no-out-link -A xorg.xkbcomp)"/bin
```
But running Xorg as root will never work with the current NixOS because systemd.

You need to make it a systemd service or whatever.
