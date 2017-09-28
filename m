From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging firefox extensions
Date: Thu, 28 Sep 2017 12:32:38 +0000
Message-ID: <15959.c332821781@nixpkgs.nixlore.dev>
In-Reply-To: <15959@nixpkgs.nixlore.dev>
References: <15959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15959#issuecomment-332821781
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  It repackages binaries made to be placed anywhere ("bundle").

I don't consider repackaging the runtime to be recompiling firefox. I'll grant that re-packaging an existing firefox runtime is inefficient, compared to patching, but patching adds a lot of friction on my end and so is infeasible. Naive application of `buildEnv` does not work.

> Can you show an example of that, please?

Sure (this is with unpublished changes ontop of master):
```nix
{
  allowUnfree = true;
  allowBroken = false;

  packageOverrides = super: let self = {
    firefoxExtensions.treestyletab = super.stdenvNoCC.mkDerivation rec {
      name = "treestyletab-${version}";
      version = "0.19.2017031101";
      src = super.fetchgit { # needs submodules for makexpi, todo: fetch
        url = "https://github.com/piroor/treestyletab";
        rev = "refs/tags/${version}";
        sha256 = "01wjb0r7dr14xg2g3g588fx436nxp6myyik2ymkag81gv1v0fia5";
      };
      nativeBuildInputs = with super; [ zip ];
      buildPhase = ''
        $shell makexpi/makexpi.sh -n treestyletab -o
      '';
      installPhase = ''
        install -m 444 -D treestyletab.xpi $out/treestyletab@piro.sakura.ne.jp.xpi
      '';
    };

    tor-browser-bundle = super.tor-browser-bundle.override {
      audioSupport = true;
      mediaSupport = true;

      extraExtensions = with self.firefoxExtensions; [ treestyletab ];
      extraPrefs = ''
        lockPref("extensions.torbutton.security_slider", 1); // 4=compat (default), 2=mid, 1=high

        // Work-around flickering in treestyletab
        pref("browser.tabs.animate", false);

        // For extraExtensions
        pref("xpinstall.signatures.required", false);
      '';
    };
  }; in self;
}
```

Changing prefs or extensions gives a nix-rebuild time of
```
nix-build . -A tor-browser-bundle  0.55s user 0.05s system 15% cpu 3.961 total
```
most of which is spent in the post fixup phase. For my purposes this feature is working to the point that the exact mechanics of it are irrelevant, though they could be greatly improved, for sure.
