From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perlPackages.MojoPg: init at 4.18
Date: Tue, 10 Mar 2020 14:11:07 +0000
Message-ID: <82189.c597106974@nixpkgs.nixlore.dev>
In-Reply-To: <82189@nixpkgs.nixlore.dev>
References: <82189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82189#issuecomment-597106974
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some thoughts:

- Using CPAN::Mini, MetaCPAN::API or [cpan.org](https://www.cpan.org/modules/01modules.index.html) to download metadata for all modules. PAUSE signs a per author [manifest](https://www.cpan.org/authors/id/M/MG/MGV/CHECKSUMS) containing sha256 sums.

- perl dependencies:
Some modules have dependencies defined in the meta, some don't. Most modules have tests, so it might be possible to figure out missing dependencies by parsing `Can't locate Foo/Bar.pm in @INC` errors.

- non-perl dependencies: 
  - From existing derivations in nixpkgs
  - By comparing from other distributions (Debians libjpeg62-turbo -> will map
    to nixpkgs.libjpeg_turbo, etc). Is this a viable approach?
  - ... other approaches?

- Generate derivations similar to `nix-generate-from-cpan`

I'll try to spend some time on this issue. Discussed a similar approach for packaging all the Raku modules with @adisbladis
