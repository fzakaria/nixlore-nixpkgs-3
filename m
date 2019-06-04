From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghc: add bash to buildInputs
Date: Tue, 04 Jun 2019 00:13:08 +0000
Message-ID: <62553.c498471158@nixpkgs.nixlore.dev>
In-Reply-To: <62553@nixpkgs.nixlore.dev>
References: <62553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62553#issuecomment-498471158
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> as we do not add `bash` to `buildInputs` in `stdenv.mkDerivation` in order to fix 5-10 derivations, why we have done that with `perl` and `buildPerlPackage` in #61631?

Bash is normally available in patchShebangs because it is already part of stdenv and included in HOST_PATH. That won't for cross compiling but it's worth supporting to avoid breaking lots of things. it's not available when you set `strictDeps = true` though. Runtime Perl seems reasonable to make available in the cross case.
