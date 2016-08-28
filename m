From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: glibc-2.24 build failure: /bin/sh: bad interpreter: No such file or directory -- missing build-sandbox-paths glibc in the build chroot
Date: Sun, 28 Aug 2016 20:42:39 +0000
Message-ID: <18015.c242998014@nixpkgs.nixlore.dev>
In-Reply-To: <18015@nixpkgs.nixlore.dev>
References: <18015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18015#issuecomment-242998014
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice edge-case! I think nix should at least warn about that happening.

I can't think of any good solution ATM; for now we could just ensure that _all_ outputs of glibc (and bash) get to the binary cache. Over the long term it might be good to get rid of this impurely passed bash altogether.
