From: "babariviere" <babariviere@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: package request: flutter
Date: Tue, 24 Dec 2019 17:11:56 +0000
Message-ID: <36759.c568780257@nixpkgs.nixlore.dev>
In-Reply-To: <36759@nixpkgs.nixlore.dev>
References: <36759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36759#issuecomment-568780257
X-GitHub-Login: babariviere
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello, I have made a PR with a working example of flutter. There is still a few missing things (like libimobiledevice and probably flutter web).

Other than that, it works with Android SDK downloaded from Android Studio, and it will detect if you have android studio installed or not.

You can install it via nix-env:
```sh
nix-env -iA flutter -f  https://github.com/babariviere/nixpkgs/tarball/flutter-init 
```

or in nix-build / nix-shell / nixos-rebuild with:
```sh
flutter = (import (builtins.fetchTarball
    "https://github.com/babariviere/nixpkgs/archive/flutter-init.tar.gz") {}).flutter;
```

You can also use beta or dev channels by replacing flutter with:
- flutterPackages.beta
- flutterPackages.dev

If you have any issue, don't hesitate to comment the PR. I will try to fix them ASAP.
