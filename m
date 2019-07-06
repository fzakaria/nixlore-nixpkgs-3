From: "gloaming" <gloaming@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Git package unnecessarily depends on GCC
Date: Sat, 06 Jul 2019 13:34:49 +0000
Message-ID: <64350.c508927038@nixpkgs.nixlore.dev>
In-Reply-To: <64350@nixpkgs.nixlore.dev>
References: <64350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64350#issuecomment-508927038
X-GitHub-Login: gloaming
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ cd $(nix-build . -A gitMinimal --no-out-link)

$ nix-store -q --tree . | grep 'gcc-7.4.0 '
|   +---/nix/store/n4q167a25rkvb043rf0sw7z4cixgv48x-gcc-7.4.0 [...]

$ ag -u n4q167a25rkvb043rf0sw7z4cixgv48x
Binary file libexec/git-core/git-stash matches.

$ strings libexec/git-core/git-stash | ag n4q167a25rkvb043rf0sw7z4cixgv48x
/nix/store/n4q167a25rkvb043rf0sw7z4cixgv48x-gcc-7.4.0/lib/gcc/x86_64-unknown-linux-gnu/7.4.0/include
** repeated 330 times **
/nix/store/n4q167a25rkvb043rf0sw7z4cixgv48x-gcc-7.4.0/lib/gcc/x86_64-unknown-linux-gnu/7.4.0/crtbegin.o
/nix/store/n4q167a25rkvb043rf0sw7z4cixgv48x-gcc-7.4.0/lib/gcc/x86_64-unknown-linux-gnu/7.4.0/crtend.o
```

No idea.
