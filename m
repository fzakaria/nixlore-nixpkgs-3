From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] udisks slimming
Date: Wed, 18 Jul 2018 05:45:05 +0000
Message-ID: <42324.c405815985@nixpkgs.nixlore.dev>
In-Reply-To: <42324@nixpkgs.nixlore.dev>
References: <42324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42324#issuecomment-405815985
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar `volume_key-0.3.11` was released, which got rid of their python2 dependency, making https://pagure.io/volume_key/pull-request/12 and the patch contained in there obsolete, possibly allowing us to remove python2 for the udisks closure too.

I tried bumping to that version, however, some of the `python3-config` magic now present in `configure.ac`doesn't get passed as include flag to `Makefile.am`.

Can you take a look?

(Btw, while you're at it, we might also want to `patchShebangs` in ``contrib/*`...)
