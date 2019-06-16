From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bmake: init at 20121212
Date: Sun, 16 Jun 2019 19:30:10 +0000
Message-ID: <63181.c502479222@nixpkgs.nixlore.dev>
In-Reply-To: <63181@nixpkgs.nixlore.dev>
References: <63181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63181#issuecomment-502479222
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jameysharp ccee4117be08f0474640e06f76a7881389fb7b47 fixes all of this and is now in `master`. Thanks for the feedback!

Also, you're right, `gnugrep` and `coreutils` weren't needed; I think I left that as an artifact of testing something while I authored the first draft privately.

`getopt` or `unixtools.getopt` should both work fine I think and are portable enough; e.g. `getopt` [was building OK on Darwin recently](https://hydra.nixos.org/job/nixpkgs/staging/getopt.x86_64-darwin), though the builders are somewhat sick it seems.

Tested this by building `libfsm` from #63229.
