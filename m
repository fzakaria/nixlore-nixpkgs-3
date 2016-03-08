From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Hardened compiler flags by default
Date: Tue, 08 Mar 2016 12:41:38 +0000
Message-ID: <12895.c193768332@nixpkgs.nixlore.dev>
In-Reply-To: <12895@nixpkgs.nixlore.dev>
References: <12895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12895#issuecomment-193768332
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We fixed the darwin stdenv yesterday evening, which caused a full rebuild. In theory release-small should build completely now and we'd probably need to see next if there is anything more failing from the whole package set.

Otherwise current state:
- x86_64-linux: no more build failures caused by hardening
- i686-linux, darwin: basic stdenv and some random test builds work
- runtime, currently only known runtime failure is loading X11 modules, investigating

Generally we'd now mostly need feedback and excessive testing on other setups, beware of broken X (fixing in progress, `bindnow` needs to be disabled on modules)
