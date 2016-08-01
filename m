From: "bburdette" <bburdette@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Elm 0.17.1 doesn't build
Date: Mon, 01 Aug 2016 13:35:35 +0000
Message-ID: <17424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17424
X-GitHub-Login: bburdette
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I'm on unstable.  When doing nix-env --upgrade, the Elm compile fails, leaving me with the previous version.  The specific error:
```
[75 of 88] Compiling Elm.Docs         ( src/Elm/Docs.hs, dist/build/Elm/Docs.o )

src/Elm/Docs.hs:102:25: error:
    • No instance for (Num Json.Indent) arising from the literal ‘2’
    • In the ‘confIndent’ field of a record
      In the expression:
        Json.Config
          {Json.confIndent = 2, Json.confCompare = Json.keyOrder keys}
      In an equation for ‘config’:
          config
            = Json.Config
                {Json.confIndent = 2, Json.confCompare = Json.keyOrder keys}
            where
                keys = ["tag", ....]
builder for ‘/nix/store/irjap10vl1idnkk0flmxjncj1nlqnagq-elm-compiler-0.17.1.drv’ failed with exit code 1
cannot build derivation ‘/nix/store/v7w2l6vjngs67z9pxmnnd91z368bw309-elm-0.17.1.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/v7w2l6vjngs67z9pxmnnd91z368bw309-elm-0.17.1.drv’ failed
```
### Steps to reproduce

Have elm installed, execute nix-env --upgrade.  Or presumably not have elm installed, be on unstable, and install it.
## Technical details
- System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)

16.09pre87733.dbd856d (Flounder)
- Nix version: (run `nix-env --version`)

nix-env (Nix) 1.11.2
- Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)

"16.09pre87733.dbd856d"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/17424
