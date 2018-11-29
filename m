From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: Add ungoogled flag to enable ungoogled-chromium patches
Date: Thu, 29 Nov 2018 20:14:39 +0000
Message-ID: <51195.c442977524@nixpkgs.nixlore.dev>
In-Reply-To: <51195@nixpkgs.nixlore.dev>
References: <51195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51195#issuecomment-442977524
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IMO this requires too much maintenance in the long term. Chromium updates a lot and each option has to be rebuilt with new updates.

This also should not be too hard to do with an overlay:

```
self: super: {
  ungoogledChromium = super.chromium.overrideAttrs (old: {
    patches = old.patches ++ [(fetchgit {
                url    = "https://github.com/Eloston/ungoogled-chromium.git";
                rev    = "70.0.3538.110-2";
                sha256 = "1mj7b2wm87s5vv0d4s00570drvfz8yf2hdbgqhrh5hfdjbp7sfll";
                postFetch = ''
                  rm -r $out/patches/debian_buster \
                        $out/patches/debian_stretch \
                        $out/patches/opensuse \
                        $out/patches/ubuntu
                  # sort according to https://github.com/Eloston/ungoogled-chromium/blob/master/config_bundles/common/patch_order.list
                  mv $out/patches/inox-patchset $out/patches/1inox-patchset
                  mv $out/patches/iridium-browser $out/patches/2iridium-browser
                  mv $out/patches/ungoogled-chromium $out/patches/3ungoogled-chromium
                  mv $out/patches/bromite $out/patches/4bromite
                '';
              })];
  });
}
```
