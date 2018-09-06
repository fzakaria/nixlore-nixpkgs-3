From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Darwin stdenv bloat
Date: Thu, 06 Sep 2018 07:37:50 +0000
Message-ID: <9655.c418995905@nixpkgs.nixlore.dev>
In-Reply-To: <9655@nixpkgs.nixlore.dev>
References: <9655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9655#issuecomment-418995905
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For the use in compiler it seems OK to have all static, even including LLVM.  The compiler shouldn't remain in closures, and this time-space tradeoff can actually help on Hydra (in Darwin case).
