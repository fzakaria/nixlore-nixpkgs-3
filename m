From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.netaddr: fix patch hash
Date: Mon, 30 Oct 2017 18:58:28 +0000
Message-ID: <30992.c340549453@nixpkgs.nixlore.dev>
In-Reply-To: <30992@nixpkgs.nixlore.dev>
References: <30992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30992#issuecomment-340549453
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@orivej: Hydra caches source files very aggressively, so once a source file gets successfully downloaded, Hydra doesn't notice anymore if the source file has changed upstream.

However, I use my own Hydra server to compile all of the packages that I use on all of my machines, so I tend to catch these kind of issues sometimes, usually either because a) by the time my Hydra server gets to download and check the hash of a source file, it has changed upstream for some reason, or b) someone has updated a package but forgot to change the source hash.

Hydra doesn't care that someone changes the URL/version of a source file - if the hash remains the same, Hydra assumes that the source file hasn't changed. But when I compile that package on my own Hydra server, I may notice the hash doesn't match because unlike NixOS's Hydra server, I may not have the previous source file cached locally, which means my Hydra server has to actually download it and check the hash.

This can actually be a bit of an annoyance for me, but fortunately it's usually easily fixed. Sometimes patches and/or source files do disappear from upstream, which can make my life a bit harder.
