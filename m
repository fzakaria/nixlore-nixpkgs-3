From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildFHSUserEnv doesn't work for non-root users in grsecurity
Date: Sat, 24 Dec 2016 09:39:19 +0000
Message-ID: <21327.c269077184@nixpkgs.nixlore.dev>
In-Reply-To: <21327@nixpkgs.nixlore.dev>
References: <21327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21327#issuecomment-269077184
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@spacekitteh I can't talk about Grsecurity because I haven't used it much, but if I understood https://github.com/NixOS/nixpkgs/issues/17460#issuecomment-237601115 correctly you won't be able to use `CLONE_NEWUSER` and, therefore, `CLONE_NEWNS` as a regular user _at all_ with current NixOS Grsecurity configuration. What this means is that you either need some sort of setuid wrapper, yes, or to disable this particular Grsecurity limitation.

See also https://github.com/NixOS/nixpkgs/issues/19047 as setuid interpreted scripts are forbidden (so Ruby is out of question).

Fakeroot won't likely help, but something like proot may (but you need to rewrite `chroot-user.rb`'s logic as `proot` call). Proot has its limitations (as it's implemented as a "debugger" which overrides several syscalls).
