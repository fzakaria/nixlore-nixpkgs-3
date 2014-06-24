From: "wavewave" <wavewave@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmake: setup-hook.sh bug fix.
Date: Tue, 24 Jun 2014 13:36:58 +0000
Message-ID: <3053.c46971196@nixpkgs.nixlore.dev>
In-Reply-To: <3053@nixpkgs.nixlore.dev>
References: <3053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3053#issuecomment-46971196
X-GitHub-Login: wavewave
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

for example, I can have that error when doing
```
$ nix-shell '<nixpkgs>' -A taskwarrior
bash: [: -v: unary operator expected
```
i.e. any packages whose build is using cmake.

After all, `[ -z "$dontUseCmakeConfigure" -a ! -v configurePhase ]` is not
a valid conditional statement as far as I can understand.
Doesn't it simply mean `[ -z "$dontUseCmakeConfigure" ] && [! -v configurePhase ]` as my patch is?

On Tue, Jun 24, 2014 at 3:09 PM, Vladimír Čunát notifications@github.com
wrote:

> Could that be a non-bash issue?
>
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/pull/3053#issuecomment-46968282.
