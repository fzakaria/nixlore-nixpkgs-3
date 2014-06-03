From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/45] Stdenv updates
Date: Tue, 03 Jun 2014 09:13:07 +0000
Message-ID: <2798.c44941227@nixpkgs.nixlore.dev>
In-Reply-To: <2798@nixpkgs.nixlore.dev>
References: <2798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2798#issuecomment-44941227
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wizeman, I've noticed [build errors of GHC](http://hydra.nixos.org/build/11314506/nixlog/1/raw) that seem to be a result of the added Grsecurity flags. I believe the problem is that those flags are added unconditionally on all platforms, i.e. in Darwin, too.
