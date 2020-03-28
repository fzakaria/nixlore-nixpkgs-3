From: "MattPColeman" <MattPColeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam fails to launch
Date: Sat, 28 Mar 2020 11:20:26 +0000
Message-ID: <76085.c605433154@nixpkgs.nixlore.dev>
In-Reply-To: <76085@nixpkgs.nixlore.dev>
References: <76085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76085#issuecomment-605433154
X-GitHub-Login: MattPColeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been having this problem for a few days now also so I guess it's still an issue.
Rolling channels back and forward, or nix-building steam from various tags including master, stable, unstable, makes no difference - I still get that failure with near-identical strace.

In fact it seems like steam isn't actually the problem, since no matter what target(s) I manually give chrootenv the same issue occurs - but chrootenv with no target doesn't completely fail. So steam isn't alone in causing this.

```
$ /nix/store/ap71q9vjw1g63l7rq2y9m5psq5pf5p8g-chrootenv/bin/chrootenv
** Message: 21:20:07.622: /nix/store/ap71q9vjw1g63l7rq2y9m5psq5pf5p8g-chrootenv/bin/chrootenv command [arguments...]


$ /nix/store/ap71q9vjw1g63l7rq2y9m5psq5pf5p8g-chrootenv/bin/chrootenv /nix/store/lb3hli8d9536g45mndwfwyi6fpny0blh-bash-interactive-4.4-p23/bin/bash
** (process:2594): ERROR **: 21:20:12.264: main: execvp(*argv, argv): No such file or directory
[1]    2593 trace trap (core dumped)  /nix/store/ap71q9vjw1g63l7rq2y9m5psq5pf5p8g-chrootenv/bin/chrootenv
```
The error even occurs in a `--pure` nix-shell, or when using a profile in which it didn't previously fail, which should be impossible. It still happens when I clear my entire configuration.nix, except for steam. It has to be caused by something which persists between rebuilds, old/new profiles and channel updates. 

I'm thinking some kind of permissions error, maybe..? Or a corrupted database? I'm familiar enough with NixOS to know that this error shouldn't occur, but not familiar enough to be able to debug it! Maddening.
