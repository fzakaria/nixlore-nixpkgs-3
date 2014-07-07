From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] RFC: collectd: enable a bunch of plugins (by adding more deps)
Date: Mon, 07 Jul 2014 21:26:23 +0000
Message-ID: <2951.c48243361@nixpkgs.nixlore.dev>
In-Reply-To: <2951@nixpkgs.nixlore.dev>
References: <2951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2951#issuecomment-48243361
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wmertens: Did you mean "so they are _not_ found"? If so, just use `.override` on the derivation, like this: `collectd = pkgs.collectd.override { optional-dep1 = null; }`. The nixos manual talks about `.override` in this chapter: http://nixos.org/nixos/manual/#sec-customising-packages.
