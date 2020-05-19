From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] handbrake: allow building from checkout
Date: Tue, 19 May 2020 14:32:05 +0000
Message-ID: <88127.c630858932@nixpkgs.nixlore.dev>
In-Reply-To: <88127@nixpkgs.nixlore.dev>
References: <88127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88127#issuecomment-630858932
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Also, did the aarch64 build failed before this PR?
>
> No clue - and I don't know where I would check...

There's a nit new tool called [hydra-check](https://github.com/makefu/hydra-check/issues). With it, I ran:

```
hydra-check --arch=aarch64-linux handbrake
```

And I got:

```
Build Status for nixpkgs.handbrake.aarch64-linux on unstable
✔ handbrake-1.1.2 from 2018-12-22 - https://hydra.nixos.org/build/86216172
```

Which is damn ancient so I don't really know what's going on. It's also worth mentioning that this didn't fail in [the CI of #86857](https://github.com/NixOS/nixpkgs/pull/86857/checks?check_run_id=645847055) so I don't know how to judge this.
