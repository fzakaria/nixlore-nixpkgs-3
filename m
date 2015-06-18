From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Merge pure-darwin stdenv
Date: Thu, 18 Jun 2015 14:33:30 +0000
Message-ID: <8363.c113174138@nixpkgs.nixlore.dev>
In-Reply-To: <8363@nixpkgs.nixlore.dev>
References: <8363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8363#issuecomment-113174138
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat the work isn't really finished yet (and isn't useful until we merge this upstream), so I haven't documented it. My vision is for there to be a somewhat general-purpose abstraction over the isolation mechanisms in Nix (chroot builds in linux, or possibly more general namespacing; sandboxing in Mac OS) and that `*impureHost*` crap is a first pass at it. `/bin/sh` is included in linux because it's also allowed in linux isolated builds (I think). Either way, the stuff isn't set in stone yet, and it's so deep in the bowels of `stdenv` that I wasn't too concerned about anyone growing too attached to the current mechanism.
