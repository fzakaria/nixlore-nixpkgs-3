From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: First-class Nix knowledge of reproducible builds
Date: Wed, 09 Sep 2015 13:07:17 +0000
Message-ID: <9731.c138903920@nixpkgs.nixlore.dev>
In-Reply-To: <9731@nixpkgs.nixlore.dev>
References: <9731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9731#issuecomment-138903920
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running in a chroot build seems mostly sufficient these days, right? It's basically a full container already, with isolated network, filesystem, PIDs, and so on.

It's not a guarantee of determinism (I don't think you can guarantee it without a proper static reasoning system), but it'll catch obvious violations and regressions.
