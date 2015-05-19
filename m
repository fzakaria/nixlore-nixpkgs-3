From: "Fuuzetsu" <Fuuzetsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/40] Ocaml enhancements
Date: Tue, 19 May 2015 06:44:02 +0000
Message-ID: <7823.c103367560@nixpkgs.nixlore.dev>
In-Reply-To: <7823@nixpkgs.nixlore.dev>
References: <7823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7823#issuecomment-103367560
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The stripper warnings are just that, warnings, and we shouldn't be putting `dontStrip = true` everywhere to skip them. Maybe in the future we will happen to need to strip something out and we'll be none the wiser.

If in general we don't want to strip for ocaml stuff, it might be worthwhile having a small builder for ocaml that sets dontStrip as well as automatically supplies ocaml as buildInput and other such stuff.
