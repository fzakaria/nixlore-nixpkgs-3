From: "jokogr" <jokogr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Traefik: 1.7.14 -> 2.2.0
Date: Sat, 04 Apr 2020 17:31:13 +0000
Message-ID: <76723.c609062650@nixpkgs.nixlore.dev>
In-Reply-To: <76723@nixpkgs.nixlore.dev>
References: <76723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76723#issuecomment-609062650
X-GitHub-Login: jokogr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* Rebased to current master.
* Updated traefik to v2.2.0.
* Switched from `buildInputs` to `nativeBuildInputs` as suggested by @Mic92.

@dali99 please, do not use words like `Package should build anyways, but it doesnt`, it gives a wrong impression of this PR.

Traefik as of now requires Go 1.14 (which is the default version currently in unstable) and NixOS 19.09 **merely** supports 1.13 and it is not working as in unstable, as you have noticed.

It happens to use this package (and NixOS module) on my servers running NixOS 19.09 and it works as intended after adding Go 1.14 in a package overlay:

```
  buildGo114Module = super.callPackage ./go-modules_generic.nix {
    go = self.buildPackages.go_1_14;
  };
  go_1_14 = super.callPackage ./go_1.14 {
    inherit (super.darwin.apple_sdk.frameworks) Security Foundation;
  };
  traefik = super.callPackage ./traefik {
    buildGoModule = self.buildGo114Module;
  };
```

The versions and the files I have copied there is left to the readers as an exercise. As I have mentioned before, I would like to focus my efforts on unstable to speed up the update process.

@rnhmjoj I will try to create a NixOS test for traefik today or tomorrow.
