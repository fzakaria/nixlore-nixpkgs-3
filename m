From: "eduarrrd" <eduarrrd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: haskell-taffybar-ghc7.8.3-0.3.0-shared broken with glib-0.13.0.1
Date: Wed, 13 Aug 2014 01:46:40 +0000
Message-ID: <3556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3556
X-GitHub-Login: eduarrrd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream bug report: https://github.com/travitch/taffybar/issues/89
```
rc/System/Taffybar/Widgets/Graph.hs:201:12:
    No instance for (glib-0.13.0.1:System.Glib.UTFString.GlibString
                       string0)
      arising from a use of ‘labelNew’
    The type variable ‘string0’ is ambiguous
    Note: there are several potential instances:
      instance glib-0.13.0.1:System.Glib.UTFString.GlibString
                 Data.Text.Internal.Text
        -- Defined in ‘glib-0.13.0.1:System.Glib.UTFString’
      instance glib-0.13.0.1:System.Glib.UTFString.GlibString [Char]
        -- Defined in ‘glib-0.13.0.1:System.Glib.UTFString’
    In a stmt of a 'do' block: l <- labelNew Nothing
    In the expression:
      do { l <- labelNew Nothing;
           labelSetMarkup l lbl;
           boxPackStart box l PackNatural 0 }
    In a case alternative:
        Just lbl
          -> do { l <- labelNew Nothing;
                  labelSetMarkup l lbl;
                  boxPackStart box l PackNatural 0 }
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/3556
