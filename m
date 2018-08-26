From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't create new project with Stack
Date: Sun, 26 Aug 2018 21:04:08 +0000
Message-ID: <45652.c416071991@nixpkgs.nixlore.dev>
In-Reply-To: <45652@nixpkgs.nixlore.dev>
References: <45652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45652#issuecomment-416071991
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried overriding `stack` to 1.7.1 in `release-18.03` but it requires lots of dependency upgrades:
```
Cabal >=2.2.0.1 && <2.3,
ansi-terminal >=0.8.0.2 && <0.9,
cryptonite ==0.25.*,
extra >=1.6.6 && <1.7,
hackage-security >=0.5.3.0 && <0.6,
hashable >=1.2.7.0 && <1.3,
hpack >=0.28.2 && <0.30,
http-client >=0.5.12.1 && <0.6,
http-conduit >=2.3.1 && <2.4,
http-types >=0.12.1 && <0.13,
memory >=0.14.16 && <0.15,
monad-logger >=0.3.28.5 && <0.4,
persistent-template >=2.5.4 && <2.6,
retry >=0.7.6.2 && <0.8,
rio >=0.1.1.0 && <0.2,
tar >=0.5.1.0 && <0.6,
text >=1.2.3.0 && <1.3,
unicode-transforms >=0.3.4 && <0.4,
unordered-containers >=0.2.9.0 && <0.3,
yaml >=0.8.29 && <0.10,
zlib >=0.6.2 && <0.7
```
after jailbreaking I'm getting build failures:
```
src/Stack/Prelude.hs:15:5: error:
    Ambiguous occurrence ‘stripCR’
    It could refer to either ‘X.stripCR’,
                             imported from ‘RIO’ at src/Stack/Prelude.hs:19:1-42
                             (and originally defined in ‘RIO.Prelude.Text’)
                          or ‘Stack.Prelude.stripCR’,
                             defined at src/Stack/Prelude.hs:153:1
```
So to upgrade we probably have to upgrade `hackage-packages.nix`.

@peti what's the procedure for that? I see that the last sync with master was b8ebbc0e3d0747a6ff4c8523a33ec2fc725f2d06 in March. Is that just a copy of `pkgs/development/haskell-modules` from `master` to `release-18.03`? It would also definitely need other changes outside `haskell-modules`. It might be too much work just before 18.09.
