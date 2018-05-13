From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] uclibc: Bump and clean
Date: Sun, 13 May 2018 22:33:15 +0000
Message-ID: <40268.c388660738@nixpkgs.nixlore.dev>
In-Reply-To: <40268@nixpkgs.nixlore.dev>
References: <40268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40268#issuecomment-388660738
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If something has bitrotted to the point of not even building anymore, and nobody has noticed it, then the right thing is to remove it. Again, d0e25d815ce610c34581860abc1269408323ca1e almost 2 years ago dropped all of the mips builds because they had been already long broken then. xbursttools should have already been removed back then.

> What do you mean? Even if I did plan to actually support uclibc (not merely make it presentable for someone else to maintain or remove), the MUSL people (of which I am not one) have, in line with there promise, not dumped musl-only patches everywhere so I would hold myself to the same standard. Does the MUSL work not look that way to you?

As of current `master`, `git grep isMusl | wc -l` gives 104 hits. About 5 of those are the declarations / some common code. 31 of those lines directly match `.*patch.*` in various random packages. Most of the rest are lines like `++ stdenv.lib.optionals stdenv.hostPlatform.isMusl [` again in various random packages which sound like more patches as well. I don't expect most of those patches going away either due to dead upstreams and things like that. They really are a necessary evil to have the packages working at all on musl, and I expect similar patches to be needed with uclibc as well. So having another set of 100 patches in various packages needs quite strong justifications on why either of musl or glibc is not good enough but uclibc is really needed.
