From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] handbrake: allow building from checkout
Date: Wed, 20 May 2020 05:49:03 +0000
Message-ID: <88127.c631251587@nixpkgs.nixlore.dev>
In-Reply-To: <88127@nixpkgs.nixlore.dev>
References: <88127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88127#issuecomment-631251587
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>   There's a nit new tool called hydra-check. With it, I ran:
>
> hydra-check --arch=aarch64-linux handbrake

Cool, didn't know that, thanks.

>   Which is damn ancient so I don't really know what's going on. It's also
>   worth mentioning that this didn't fail in the CI of #86857 so I don't know
>   how to judge this.

So 1.1.2 was the last version built by hydra but it's not hydra building the PRs.

Turns out it was the `--harden` flag that broke things on ARM, so now it's conditional.
