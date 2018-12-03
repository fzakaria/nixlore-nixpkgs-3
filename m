From: "neilmayhew" <neilmayhew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mythes: doesn't build on master
Date: Mon, 03 Dec 2018 23:52:06 +0000
Message-ID: <51297.c443915370@nixpkgs.nixlore.dev>
In-Reply-To: <51297@nixpkgs.nixlore.dev>
References: <51297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51297#issuecomment-443915370
X-GitHub-Login: neilmayhew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I checked whether adding `doCheck = false` would solve the problem, but `example` is in `noinst_PROGRAMS` and not `check_PROGRAMS`, so it gets built whenever the library is built. A patch to change this would be more elegant and could be submitted upstream, but it's more work than a simple nix patch.
