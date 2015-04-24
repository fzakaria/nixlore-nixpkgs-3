From: "jraygauthier" <jraygauthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cabal derivations with `editedCabalFile` field are broken by new hackage metadata revisions
Date: Fri, 24 Apr 2015 01:16:11 +0000
Message-ID: <7532.c95766664@nixpkgs.nixlore.dev>
In-Reply-To: <7532@nixpkgs.nixlore.dev>
References: <7532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7532#issuecomment-95766664
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Found the code snipped that would have to be adapted for the cabal part:

```
              ${let newCabalFile = fetchurl {
                      url = "http://hackage.haskell.org/package/${self.fname}/${self.pname}.cabal";
                      sha256 = self.editedCabalFile;
                    };
                in
                  optionalString (self.editedCabalFile or "" != "") ''
                    echo "Replace Cabal file with edited version ${newCabalFile}."
                    cp ${newCabalFile} ${self.pname}.cabal
                  ''
              }${optionalString self.jailbreak "${jailbreakCabal}/bin/jailbreak-cabal ${self.pname}.cabal"}
```

in https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/cabal/default.nix#L199

Making sure we always fetch the newCabalFile using revision aware url. E.g:

```
url = "http://hackage.haskell.org/package/${self.fname}/revision/{self.editedCabalFileRevision}.cabal";
```

Maybe support backward compatibility by defaulting to latest revision or
revision `0` when field `editedCabalFileRevision` not available?
