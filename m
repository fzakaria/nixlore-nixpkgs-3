From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add Z3 dependency for Cryptol REPL users
Date: Sat, 10 Sep 2016 20:49:23 +0000
Message-ID: <18490.c246139424@nixpkgs.nixlore.dev>
In-Reply-To: <18490@nixpkgs.nixlore.dev>
References: <18490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18490#issuecomment-246139424
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Another thought (not sure if this is possible): can Haskell packages have separate outputs? If only the REPL binary depends on Z3 and we use wrapProgram on the bin output, will the lib output depend on Z3?

Yes, that would be a good solution indeed. Users of the REPL would probably want Z3, but users of the library don't necessarily want it. I suppose it would also be okay to add Z3 to the package available as `pkgs.cryptol` but not to `pkgs.haskellPackages.cryptol`.
