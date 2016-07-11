From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Separate fix-point from config importing hacks and other impurities
Date: Mon, 11 Jul 2016 17:21:49 +0000
Message-ID: <16826.c231802768@nixpkgs.nixlore.dev>
In-Reply-To: <16826@nixpkgs.nixlore.dev>
References: <16826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16826#issuecomment-231802768
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@zimbatm I'm a bit confused. You mean impure.nix becomes an "elaborating identify function" i.e. you get back `defaults // args`, and then something else chains that with `pkgs/top-level`? I suppose, but I missing what that would accomplish. One can always just call `pkgs/top-level` directly---you miss the min version checks in `/default.nix` but otherwise everything will just work.
