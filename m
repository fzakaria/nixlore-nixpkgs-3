From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Android Studio improvements
Date: Wed, 01 Aug 2018 22:43:51 +0000
Message-ID: <44310.c409749095@nixpkgs.nixlore.dev>
In-Reply-To: <44310@nixpkgs.nixlore.dev>
References: <44310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44310#issuecomment-409749095
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@LnL7 Looking at the last line:
```
attribute 'gconf' missing, at /var/lib/ofborg/checkout/repo/38dca4e3aa6bca43ea96d2fcc04e8229/mr-est/eval-2-shlevy.ewr1.nix.ci/pkgs/applications/networking/instant-messengers/gitter/default.nix:16:6
```
I think this was actually due to https://github.com/NixOS/nixpkgs/commit/e090fb29672530c14bb14b153fabdca2280835b0, but thank you very much for the notification anyway :smile:.

From the fist lines it definitely looks like this PR is responsible:
```
trace: android-studio-preview and androidStudioPackages.preview are old aliases
and will be dropped at some point, please use androidStudioPackages.beta
instead (corresponds to the correct channel name).
```
But that's actually supposed to be there (when building android-studio-preview or androidStudioPackages.preview), I'm not sure if that was a good idea though, let's hope this doesn't cause any problems with Hydra... (if it does or if we don't want this, we can revert https://github.com/NixOS/nixpkgs/pull/44310/commits/88bfbf6c7d2308b59f1ca69169c8c9853815ae6b)
