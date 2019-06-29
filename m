From: "gloaming" <gloaming@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fix haskellPackages.c2hsc tests: Cannot find executable '/usr/bin/gcc'
Date: Sat, 29 Jun 2019 21:29:23 +0000
Message-ID: <63764.c506988425@nixpkgs.nixlore.dev>
In-Reply-To: <63764@nixpkgs.nixlore.dev>
References: <63764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63764#issuecomment-506988425
X-GitHub-Login: gloaming
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Offending line: https://github.com/jwiegley/c2hsc/blob/acae60b64b828407211e09e82c30306fe156e4f9/Data/C2Hsc.hs#L51

Quick bodge:
```
preBuild = ''
  substituteInPlace Data/C2Hsc.hs --replace '"/usr/bin/gcc"' '"gcc"'
'';
```

I have a possible fix for the upstream package: https://github.com/gloaming/c2hsc/commit/0173aff4d970a8cb3c8a8c64486815c1540eb4fe

But to run without `gcc` already on the path, it also needs a wrapper:
```
buildTools = [ pkgs.makeWrapper ];
postInstall = ''
  wrapProgram $out/bin/c2hsc --prefix PATH : ${pkgs.gcc}/bin
'';
```
But `haskell-packages.nix` says that's it's auto-generated. Where are these instructions supposed to be placed?
