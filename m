From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] systemd: patch to build on musl
Date: Sat, 25 Apr 2020 10:15:59 +0000
Message-ID: <37715.c619355970@nixpkgs.nixlore.dev>
In-Reply-To: <37715@nixpkgs.nixlore.dev>
References: <37715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37715#issuecomment-619355970
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

there are some parts in musl lacking that we really need in order to make it work on NixOS as far as I know.

Most importantly; the ability to dispatch calls to `nscd` so that you can use `nss` modules.  Systemd ecosystem relies heavily on `nss` and I don't see that working on NixOS + musl any time soon..

Systemd is heavily dependend on `glibc` semantics and upstream doesn't seem very warm in supporting  adaptations to work around `musl` bugs https://github.com/systemd/systemd/issues/10130

Given the `systemd` maintainer team on NixOS is already pretty spread thin and we can not piggyback on upstream helping with this either, I do not think we can do a good job at maintaining an alternative libc in a bug-free manner. We already have enough glibc/nscd bugs to manage today.

We have recently been trying really hard to reduce the custom amount of patches that we carry to below 10 and preferably to 0; so that we can keep up with `systemd-stable` better and ship updates to our users quicker. This PR introduces another 53 patches which we would have to maintain which I don't have any interest in myself.

I'm not opposed to merging this under some alternative package name; but I will not be putting time in maintaining this myself.
