From: "notpeelz" <notpeelz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] upwork: init at 5.3.3-883
Date: Thu, 16 Apr 2020 20:42:20 +0000
Message-ID: <85396.c614884168@nixpkgs.nixlore.dev>
In-Reply-To: <85396@nixpkgs.nixlore.dev>
References: <85396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85396#issuecomment-614884168
X-GitHub-Login: notpeelz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running `/opt/Upwork/upwork` in `nix-shell --pure` seems to fail:
```
No protocol specified

(upwork:29262): Gtk-WARNING **: 16:39:07.676: cannot open display: :0
```

Running `/bin/upwork` (the symlink) causes it to segfault in an impure shell:
```
[1]    28927 segmentation fault (core dumped)  /nix/store/y0150qnl83w9ida3ir2al5b5i76nqnyg-upwork-5.3.3-883/bin/upwork
```
In a pure shell however, the symlink gives the same "No protocol specified" error.

Tested with `HOME="$(mktemp -d)" nix-shell --pure`
