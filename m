From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixpkgs does not evaluate
Date: Sat, 25 Nov 2017 15:37:49 +0000
Message-ID: <31884.c346947827@nixpkgs.nixlore.dev>
In-Reply-To: <31884@nixpkgs.nixlore.dev>
References: <31884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31884#issuecomment-346947827
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat I don't quite get how Hydra can evaluate this one
https://github.com/NixOS/nixpkgs/blob/bdce7d3a04ea3ebaebe033da13e3c6651845e45f/pkgs/applications/science/machine-learning/sc2-headless/default.nix
Does it use some undocumented Nix feature to ignore `throw` and `assert`?

Here is what goes on when one tries to use `.override`:
```
$ nix eval "(with import <nixpkgs> {}; builtins.attrNames (sc2-headless.override {licenseAccepted = true;}))"
error: You must accept the Blizzard® Starcraft® II AI and Machine Learning License at
https://blzdistsc2-a.akamaihd.net/AI_AND_MACHINE_LEARNING_LICENSE.html
by setting nixpkgs config option 'sc2-headless.accept_license = true;'
```
Wait, but I have actually set `licenseAccepted = true;`! With my change this becomes:
```
$ nix eval "(with import ./. {}; builtins.attrNames (sc2-headless.override {licenseAccepted = true;}))"
[ "__ignoreNulls" "all" "args" "buildInputs" "builder" "configureFlags" "drvAttrs" "drvPath" "installPhase" "meta" "name" "nativeBuildInputs" "out" "outPath" "outputName" "outputUnspecified" "override" "overrideAttrs" "overrideDerivation" "passthru" "preFixup" "propagatedBuildInputs" "propagatedNativeBuildInputs" "src" "stdenv" "system" "type" "unpackCmd" "userHook" "version" ]

$ nix build "(with import ./. {}; sc2-headless)"
error: You must accept the Blizzard® Starcraft® II AI and Machine Learning License at
https://blzdistsc2-a.akamaihd.net/AI_AND_MACHINE_LEARNING_LICENSE.html
by setting nixpkgs config option 'sc2-headless.accept_license = true;'
```
@7c6f434c good point. Haven't thought about these collections. Well, small step at a time then
