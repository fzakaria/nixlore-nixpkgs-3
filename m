From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.scikitlearn: 0.20.3 -> 0.21.2
Date: Sat, 22 Jun 2019 13:21:02 +0000
Message-ID: <63591.c504665392@nixpkgs.nixlore.dev>
In-Reply-To: <63591@nixpkgs.nixlore.dev>
References: <63591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63591#issuecomment-504665392
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fails on darwin (tested macos 10.13) due to lack of `omp.h`, to fix, add to `buildInputs`: `++ stdenv.lib.optional stdenv.cc.isClang llvmPackages.openmp` ...or something like that...
