From: "FirelightFlagboy" <FirelightFlagboy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/shells-environment: fix binsh activation leaving stale /.bin.tmp directory
Date: Fri, 18 Dec 2026 07:22:52 +0000
Message-ID: <603960.c7833429536@nixpkgs.nixlore.dev>
In-Reply-To: <603960@nixpkgs.nixlore.dev>
References: <603960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603960#issuecomment-7833429536
X-GitHub-Login: FirelightFlagboy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261218072252.gafjcq_e8bxp0-S1YYpx0DqrIxNYor1HaO8g8-JPbgc@z>

> Maybe print a warning and leave /.bin.tmp around so users can see what they need to migrate?

The warning message would give more indication on what's wrong, but will require a manual action on user behalf.
Not sure how it would play with `security.ipa.shells`.

On my case the content of `/.bin.tmp` is not relevant:

```
$ ls -l /.bin.tmp
lrwxrwxrwx - root 21 Apr  2024 󰡯 bash -> /nix/store/a1s263pmsci9zykm5xcdf7x9rv26w6d5-bash-5.2p26/bin/bash
lrwxrwxrwx - root 17 Dec 22:43 󰡯 bin -> usr/bin
```

> Tho I do not use `security.ipa`
