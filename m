From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qutebrowser: shorten launch time marginally if an instance is already running
Date: Sat, 07 Jul 2018 15:55:19 +0000
Message-ID: <42839.c403225020@nixpkgs.nixlore.dev>
In-Reply-To: <42839@nixpkgs.nixlore.dev>
References: <42839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42839#issuecomment-403225020
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Setting `withSocatTrick = true` currently requires rebuilding the whole qutebrowser derivation. I propose to make a wrapper derivation instead, which just takes the binary from the original derivation and wraps it into its own $out. Then a rebuild isn't needed when a user sets this flag to true.
