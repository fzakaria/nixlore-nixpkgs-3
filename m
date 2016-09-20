From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Spock-api-ghcjs_doesn=E2=80=99t_find_ghcjs-base?=
Date: Tue, 20 Sep 2016 13:49:56 +0000
Message-ID: <18789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18789
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
Configuring Spock-api-ghcjs-0.11.0.0...
Setup: At least the following dependencies are missing:
ghcjs-base -any
```

``` nix
  "Spock-api-ghcjs" = callPackage
    ({ mkDerivation, aeson, base, bytestring, ghcjs-base, hvect
     , Spock-api, text
     }:
     mkDerivation {
       pname = "Spock-api-ghcjs";
       version = "0.11.0.0";
       sha256 = "d533e4e76c50e8120675d0bbe1c7dd8d6909a4c7455cf0eea2ee75b7d868518c";
       libraryHaskellDepends = [
         aeson base bytestring ghcjs-base hvect Spock-api text
       ];
       jailbreak = true;
       homepage = "https://www.spock.li";
       description = "Another Haskell web framework for rapid development";
       license = stdenv.lib.licenses.bsd3;
       # broken = true;
     }) {ghcjs-base = null;};
```

Note that it’s marked broken by default.
There’s one other package that wants `ghcjs-base`, `fwgl-javascript`, and it’s also marked as broken. That package has the same problem.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/18789
