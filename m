From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GHC too big for Hydra (aarch64 ATM)
Date: Tue, 21 Apr 2020 07:29:34 +0000
Message-ID: <66277.c617005315@nixpkgs.nixlore.dev>
In-Reply-To: <66277@nixpkgs.nixlore.dev>
References: <66277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66277#issuecomment-617005315
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

An example recurring issue is `pandoc`, even as a build-time dependency to build docs.  It has 2-3 GB closure size right now (on x86_64-linux as well, it's mainly ghc).  That's not very resource-friendly, and most users of such tools don't need profiling or debugging symbols.  I do understand that human time to do this better is valuable as well...
