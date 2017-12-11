From: "ixmatus" <ixmatus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging request: Daedalus wallet
Date: Mon, 11 Dec 2017 06:44:21 +0000
Message-ID: <32516.c350635704@nixpkgs.nixlore.dev>
In-Reply-To: <32516@nixpkgs.nixlore.dev>
References: <32516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32516#issuecomment-350635704
X-GitHub-Login: ixmatus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm that after producing the standalone electron node app for Daedalus and patching the elf binary that the wallet app runs.

Something to be aware of though: Daedalus is not the _whole_ wallet. It is only the frontend app and it needs the cardano-sl backend server running. The macapp and the windows app handle this in one bundle.

So we have two hurdles that make this tough to package in Nix right now:

1. No pre-built binaries for the Daedalus front-end application for Linux that we can, say, `fetchurl` or `fetchFromGitHub`; it must be produced by hand
2. Daedalus is _only_ a front-end application and needs the backend which is provided by `cardano-sl` - this does have Nix build instructions and can be packaged but might be better added as a NixOS module with a systemd unit, at least that's what I've done on my own machine
