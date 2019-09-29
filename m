From: "florianjacob" <florianjacob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Matomo (module, package) updates
Date: Sun, 29 Sep 2019 19:29:03 +0000
Message-ID: <69342.c536333279@nixpkgs.nixlore.dev>
In-Reply-To: <69342@nixpkgs.nixlore.dev>
References: <69342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69342#issuecomment-536333279
X-GitHub-Login: florianjacob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The code looks good, thanks for getting the code up to date! :) Have yet to test it though.

If you use and feel responsible for the matomo package, feel free to add yourself to the maintainers array to gain some authority when ryan's bot creates an upgrade PR and you tested that it works.

I personally won't commit to maintain beta version in nixpkgs, but I won't object if you do.
As mentioned on IRC, I personally would let the user do something like this (did not test it, but should work), document this in the `package` option, and would think of a helper function to simplify this for the user:

```nix
services.matomo.package = pkgs.matomo.overrideAttrs (oldAttrs: {
    version = "3.12.0b3";
    src = fetchurl {
      url = "https://builds.matomo.org/matomo-${version}.tar.gz";
      sha256 = "1n7b8cag7rpi6y4145cll2irz3in4668jkiicy06wm5nq6lb4bdf";
    };
});
```
