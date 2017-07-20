From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/79] Fixes for various bugs introduced by stdenv update in staging
Date: Thu, 20 Jul 2017 15:26:23 +0000
Message-ID: <27522.c316739322@nixpkgs.nixlore.dev>
In-Reply-To: <27522@nixpkgs.nixlore.dev>
References: <27522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27522#issuecomment-316739322
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I disagree with the `CONTRIBUTOR` part. First, I've never used `nox` myself, so I'm hesistant to make it a hard requirement for other contributors. 

Second, requiring somebody to test all reverse dependencies is pretty extreme: for example, it would require that if you upgrade gcc, you have to test *every* package before even opening a PR. Making sure that reverse dependencies keep working is also the responsibility of the maintainers of those packages! (For example, I'm going to merge the GCC 5 -> 6 upgrade soon, and I'm sure not going to fix every obscure package myself...)
