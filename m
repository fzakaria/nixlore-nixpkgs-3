From: "kwohlfahrt" <kwohlfahrt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] quartus: init at 19.1.0.670
Date: Mon, 13 Jan 2020 13:20:30 +0000
Message-ID: <75561.c573659733@nixpkgs.nixlore.dev>
In-Reply-To: <75561@nixpkgs.nixlore.dev>
References: <75561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75561#issuecomment-573659733
X-GitHub-Login: kwohlfahrt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got rid of the custom message. Note that `nix-store --add` produces a different store path compared to `nix-store --add-fixed sha256` and `nix-prefetch-url`. Could you try again using one of the latter two methods @doronbehar?

Regarding `vsim`/`libpng12`: Adding `libpng12` to `multipkgs` is insufficient, I still get the error below.

```
Initialization problem, exiting.

    while executing
"InitializeINIFile quietly"
    invoked from within
"ncFyP12 -+"
    (file "/mtitcl/vsim/vsim" line 1)
** Fatal: Read failure in vlm process (0,0)
```

I assume this occurs if `libpng` is linked anywhere instead of `libpng12` - I'm not sure how these versions are resolved at runtime. So far, the only fix I've found is the overlay approach, so all libraries that depend on `libpng` are rebuilt with `libpng12`. For example, `freetype` depends on `libpng`, so that must be overridden. But then `fontconfig` depends on `freetype`, so I need to override `fontconfig`'s `freetype` dependency with the one we just built. I imagine there are a fair few `libpng` dependencies buried somewhere in the X11 requirements as well, so I don't think it is practical to do this one package at a time.

This is also my reasoning for splitting out the ModelSim package - these overridden won't be available from the Nix cache, and I would prefer to use the up-to-date libraries where they don't cause issues.

PS - I didn't summon the extra reviewers, that happened automatically.
