From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: staging: fetchurl failures
Date: Sat, 15 Jul 2017 17:06:26 +0000
Message-ID: <27406.c315547912@nixpkgs.nixlore.dev>
In-Reply-To: <27406@nixpkgs.nixlore.dev>
References: <27406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27406#issuecomment-315547912
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, there's a slight problem in that particular commit, as it doesn't count on `configureFlags` being `null` and some other that I couldn't solve immediately, but the `fetchurl` problems bother me much more (now reproduced by Hydra as well).  It's possible my (partial) bisection got off at some point, as it's possibly not completely deterministic failure...
