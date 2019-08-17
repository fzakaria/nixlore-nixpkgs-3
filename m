From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/systemd: install sysctl snippets
Date: Sat, 17 Aug 2019 21:12:19 +0000
Message-ID: <66482.c522270910@nixpkgs.nixlore.dev>
In-Reply-To: <66482@nixpkgs.nixlore.dev>
References: <66482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66482#issuecomment-522270910
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'd be curious to know about when the coredump performance becomes critical though ;-)

@flokli I have observed many times that when a program with a couple GB resident memory core dumps, systemd's coredump program was spinning on 100% CPU for many minutes, while `core` terminated almost instantly.

Probably it's [this issue](https://lists.freedesktop.org/archives/systemd-devel/2015-April/031357.html).

I didn't investigate it, I just found it very annoying to have to wait so long.
