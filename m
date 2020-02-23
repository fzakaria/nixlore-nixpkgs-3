From: "crawford" <crawford@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildRustPackage: add support for non-default bins
Date: Sun, 23 Feb 2020 15:09:19 +0000
Message-ID: <80869.c590078178@nixpkgs.nixlore.dev>
In-Reply-To: <80869@nixpkgs.nixlore.dev>
References: <80869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80869#issuecomment-590078178
X-GitHub-Login: crawford
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In my case, I’m trying to package sccache-dist separately from sccache (which is already packaged by someone else). Both sccache and sccache-dist are designed to be used on their own or in conjunction, so I think it makes sense to allow these to be installed independently. If I were to use `--bins` in the sccache-dist derivation, that would cause a conflict with the sccache derivation (both would install `sccache`).
