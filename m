From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services/spacecookie: init
Date: Tue, 10 Dec 2019 13:42:10 +0000
Message-ID: <75103.c564037199@nixpkgs.nixlore.dev>
In-Reply-To: <75103@nixpkgs.nixlore.dev>
References: <75103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75103#issuecomment-564037199
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I updated the pull-request to an improved version that would work with the current version of spacecookie.

I noticed a bit of an annoyance though: Due to a bug in `spacecookie`, it would always call `setuid` and `setgid` even if it doesn't run as root or already uses the right user/group. I already prepared a fix, also making the `user` config parameter optional, which ~I could release in the next few days~ I have released as 0.2.1.1. That update will hopefully be part of `haskellPackages` within the next few weeks.

Also I'd love to solve the `DynamicUser`-Problem, but I'm not sure, it's possible to setup a systemd socket that can be used by a `DynamicUser`.
