From: "abliss" <abliss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package `gitfs` doesn't work (needs to write `/var/lib/gitfs`)
Date: Wed, 18 Sep 2019 20:05:32 +0000
Message-ID: <68986.c532844587@nixpkgs.nixlore.dev>
In-Reply-To: <68986@nixpkgs.nixlore.dev>
References: <68986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68986#issuecomment-532844587
X-GitHub-Login: abliss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wasn't sure.

I thought the gitfs owners might well reply that when gitfs is packaged,
e.g. for Debian, it's expected that the packagers would include a
preinstall script granting access to /var/lib/gitfs. From my understanding
of nix this doesn't really seem possible, so maybe whoever packages gitfs
for nixos should patch gitfs? Maybe upstream would accept a patch to make
the path configurable? Or maybe gitfs will just turn out to be
fundamentally incompatible with nix for some reason, in which case I might
suggest that the nixos packagers should remove the gitfs package.
