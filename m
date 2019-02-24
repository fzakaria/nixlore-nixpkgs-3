From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Typed `nixpkgs.config` with Gentoo-like use-flags
Date: Sun, 24 Feb 2019 15:26:45 +0000
Message-ID: <56227.c466786554@nixpkgs.nixlore.dev>
In-Reply-To: <56227@nixpkgs.nixlore.dev>
References: <56227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56227#issuecomment-466786554
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Something like this ought to work (untested):

```nix
let

  use = config.use;

  useModule = opts: {
    options = mapAttrs (name: value: mkOption (builtins.removeAttrs value [ "extra" ])) opts;
    config = mapAttrs (name: value: value.extra use.${name}) (filterAttrs (name: value: value ? extra) opts);
  };

in {

  imports = [ (useModule {

    headless = {
      default = false;
      description = "Whether to build nixpkgs packages for a headless system.";
    };

    X = {
      feature = "X11";
      default = !use.noGraphics;
      extra = whenDisabled {
        x11Support = false;
        withX = false;
      };
    };

  })];

}
```
