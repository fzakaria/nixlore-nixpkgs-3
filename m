From: "Mathnerd314" <Mathnerd314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: R package download succeeding in spite of failing from cran.stat.unipd.it
Date: Thu, 10 Dec 2015 02:23:41 +0000
Message-ID: <11584.c163465566@nixpkgs.nixlore.dev>
In-Reply-To: <11584@nixpkgs.nixlore.dev>
References: <11584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11584#issuecomment-163465566
X-GitHub-Login: Mathnerd314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This could be fixed in Nixpkgs' fetchurl, by checking the hash before considering the download to be successful: https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/fetchurl/builder.sh#L36

Or there could be more work on Nix's builtin fetchurl implementation.
