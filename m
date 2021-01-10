From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Read-only etc
Date: Sun, 10 Jan 2021 10:10:05 +0000
Message-ID: <3192.c757449774@nixpkgs.nixlore.dev>
In-Reply-To: <3192@nixpkgs.nixlore.dev>
References: <3192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3192#issuecomment-757449774
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>ah `passwd` has a `chroot` option, so it could also be wrapped to chroot into a different location in /var..

Note that patching the default location will also work with setuid installation, but using chroot options is true-root-only. Funnily enough, you need more than just the auth files inside the chroot (I use this, and I ended up bind-mounting the basic tools into chroot, too — not that surprising given PAM loading DSOs with modules).
