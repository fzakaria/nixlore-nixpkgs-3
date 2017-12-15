From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixpkgs unstable breaks stackage 7.XX
Date: Fri, 15 Dec 2017 11:43:26 +0000
Message-ID: <32704.c351986004@nixpkgs.nixlore.dev>
In-Reply-To: <32704@nixpkgs.nixlore.dev>
References: <32704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32704#issuecomment-351986004
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The easiest fix would be to alias ghc801 to ghc802

Unfortunately this breaks many packages that have a version bound on ghc:
```
± stack build intero
Error: While constructing the build plan, the following exceptions were encountered:
In the dependencies for haskeline-0.7.2.3:
    directory-1.3.0.0 from stack configuration does not match >=1.1 && <1.3 (latest matching version is 1.2.7.1)
needed due to intero-0.1.19 -> haskeline-0.7.2.3
In the dependencies for intero-0.1.19:
    ghc-8.0.2 from stack configuration does not match >=7.8 && <8.0.2
needed since intero is a build target.
Some potential ways to resolve this:
  * Recommended action: try adding the following to your extra-deps in /home/gebner/tip-tools/stack.yaml:
- directory-1.2.7.1
  * Set 'allow-newer: true' to ignore all version constraints and build anyway.
  * You may also want to try using the 'stack solver' command.
Plan construction failed.
```
