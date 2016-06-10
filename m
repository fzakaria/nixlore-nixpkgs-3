From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Rework grsecurity support
Date: Fri, 10 Jun 2016 11:43:01 +0000
Message-ID: <16107.c225161010@nixpkgs.nixlore.dev>
In-Reply-To: <16107@nixpkgs.nixlore.dev>
References: <16107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16107#issuecomment-225161010
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tuning for desktop use means prioritizing casual desktop users, e.g., minimising re-compilation and favoring compatibility with applications such as firefox and chromium, preferably wine as well. For headless servers you probably want to compile your own kernel with everything hard-coded. If you're doing anything security sensitive, I don't know that using an off-the-shelf distro kernel is such a good idea.

My opinion is that even if you were to be able to boot this kernel with all sysctls disabled, you're still in pretty good shape, but it is possible to switch into a profile that, upon boot, will have certain chroot restrictions disabled, for example. But you still have mandatory PaX memory hardening, memory sanitization, and address space layout randomization, &c. 

If somebody wants a `_nixos_server` variant, I encourage them to step up and maintain it, I'm not going to. Given the severe usability bugs that have gone unnoticed for a long time, I'm quite certain that a proliferation of variants does nothing but give the illusion of choice.
