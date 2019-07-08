From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] cling: init at 0.7.0
Date: Mon, 08 Jul 2019 14:25:22 +0000
Message-ID: <64319.c509247319@nixpkgs.nixlore.dev>
In-Reply-To: <64319@nixpkgs.nixlore.dev>
References: <64319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64319#issuecomment-509247319
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think cling doesn't need llvm or clang binaries to operate, so we could strip those away.

When we build out clang and llvm in separate derivations, first build `llvm`, then use that to build `clang`. We should be able to do the same thing with the patched versions of llvm and clang that cling requires.

@Axel-Naumann, if you know, could you please tell us, is it possible to build `cling` out-of-tree against already installed copy of llvm and clang?
