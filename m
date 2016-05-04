From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellPackages.Yi is broken
Date: Wed, 04 May 2016 09:12:20 +0000
Message-ID: <14967.c216804952@nixpkgs.nixlore.dev>
In-Reply-To: <14967@nixpkgs.nixlore.dev>
References: <14967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14967#issuecomment-216804952
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [nix-shell:~/src/haskell/yi]$ gcc --print-file-name=libstdc++.so
> libstdc++.so

This really seems the root cause of all this, probably a regression since splitting `gcc`.
