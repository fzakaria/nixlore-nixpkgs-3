From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fix haskellPackages.c2hsc tests: Cannot find executable '/usr/bin/gcc'
Date: Sun, 30 Jun 2019 04:30:00 +0000
Message-ID: <63764.c507006634@nixpkgs.nixlore.dev>
In-Reply-To: <63764@nixpkgs.nixlore.dev>
References: <63764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63764#issuecomment-507006634
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

overrides for generated packages should go into pkgs/development/haskell-modules/configuration-common.nix
c2hsc looks for gcc via findExecutable and I believe this function is used by other packages too. so putting gcc in path could be a solution ?
