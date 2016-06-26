From: "Baughn" <Baughn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] factorio: mod management via nix
Date: Sun, 26 Jun 2016 19:34:08 +0000
Message-ID: <16516.c228618177@nixpkgs.nixlore.dev>
In-Reply-To: <16516@nixpkgs.nixlore.dev>
References: <16516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16516#issuecomment-228618177
X-GitHub-Login: Baughn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The factorio package is not cached because there's no way to download it unless you supply a username and password. The headless package may be cached, so you could ask for that.

I don't think the approach you're taking in this PR is maintainable, however. Who's going to keep them up to date?

Plus, there's an official mod manager coming out soon. I'd suggest waiting until it does, then see if you can convert and import the dependency graph from that. Automatic updates are far more likely to stay updated than any kind of manually-written list.
