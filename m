From: "guibou" <guibou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Overriding gtk2hs-buildtools through overrides is not complete
Date: Wed, 24 Oct 2018 15:38:56 +0000
Message-ID: <48891.c432710409@nixpkgs.nixlore.dev>
In-Reply-To: <48891@nixpkgs.nixlore.dev>
References: <48891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48891#issuecomment-432710409
X-GitHub-Login: guibou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm hitting the same issue. I solved it manually by removing `gtk2hs-buildtools` from the `nativeBuildInputs`. e.g.:

```
       hackGtk2Hs = p : p.overrideAttrs (oldAttrs: {
         nativeBuildInputs = (builtins.filter
                (p : 
                   !isNull p &&
                   (builtins.parseDrvName (p.name)).name != "gtk2hs-buildtools") 
                oldAttrs.nativeBuildInputs
            ) ++ [self.gtk2hs-buildtools];
       });

       glib = hackGtk2Hs (super.glib);
       gio = hackGtk2Hs super.gio;
       cairo = hackGtk2Hs super.cairo;
       pango = hackGtk2Hs super.pango;
```
