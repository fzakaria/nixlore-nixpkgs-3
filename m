From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gap : 4.4.12 -> 4.8.3
Date: Fri, 03 Jun 2016 14:21:19 +0000
Message-ID: <15939.c223591960@nixpkgs.nixlore.dev>
In-Reply-To: <15939@nixpkgs.nixlore.dev>
References: <15939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15939#issuecomment-223591960
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ChrisJefferson generally, the `patchShebangs` helper will be able to rewrite shebangs to use in-store paths. An easy solution is to add `patchShebangs .` in one of the `pre*` hooks. Otherwise, you could specifically patch the file in question with `substituteInPlace myfile --replace '#! /usr/bin/env bash' "#! $shell"` or something like that.
