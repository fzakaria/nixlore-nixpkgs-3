From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rustc with musl target
Date: Thu, 03 Dec 2020 15:04:54 +0000
Message-ID: <71195.c738056978@nixpkgs.nixlore.dev>
In-Reply-To: <71195@nixpkgs.nixlore.dev>
References: <71195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71195#issuecomment-738056978
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can find another example here: https://github.com/petabyteboy/chaostomato/blob/main/default.nix
It uses naersk instead of buildRustPackage, the it might still be useful and the binary cache has the compiler you probably want to use.
The CI for that that repository uses the binary cache at https://chaostomato.cachix.org/. You should be able to reproduce the result using this command:
```
nix build -f https://github.com/petabyteboy/chaostomato/archive/a3349078b9625d204aee7f9994e019d7f58a1ce5.tar.gz \
  --option trusted-public-keys "chaostomato.cachix.org-1:MtFdKLf8Hkmsih2TNxX8X3mnQdR0Xr8+BHpQoVr1TE8= cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=" \
  --option substituters "https://chaostomato.cachix.org https://cache.nixos.org/" \
  pkgsStatic.chaostomato
```
