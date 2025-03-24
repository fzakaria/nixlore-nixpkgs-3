From: "carlosdagos" <carlosdagos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cntlm.password is broken and should be removed
Date: Mon, 24 Mar 2025 09:56:54 +0000
Message-ID: <25635.c2747529881@nixpkgs.nixlore.dev>
In-Reply-To: <25635@nixpkgs.nixlore.dev>
References: <25635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25635#issuecomment-2747529881
X-GitHub-Login: carlosdagos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been pinged and happy to help, however I've never actually touched the service file, just the package where I added support for darwin.

The first thing that strikes me is:

https://github.com/NixOS/nixpkgs/blob/9bb40293fecb886529c96069504a31dfdaa5ddc9/nixos/modules/services/networking/cntlm.nix#L12-L21

Surely the `lighttpd.conf` file write is a mistake? I have not used cntlm in quite some time (I can recommend using `alpaca` instead [^1] -- but that's neither here nor there) but I'm _fairly sure_ that `lighthttpd` and `cntlm` have very little to do with each other? Anyway that's just a file name issue. 

Secondly, I don't know if the `password` config option should be removed, but it's indeed a valid field and incorrectly undocumented, perhaps correctly documenting it and [noting that it's an unsafe way of doing things](https://github.com/versat/cntlm/blob/master/doc/cntlm.conf#L16-L19) is the adequate way forward?

[^1]: https://github.com/samuong/alpaca
