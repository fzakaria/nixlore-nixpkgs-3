From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thunderbird-bin: 38.3.0 -> 38.4.0
Date: Fri, 25 Dec 2015 15:33:23 +0000
Message-ID: <11319.c167245646@nixpkgs.nixlore.dev>
In-Reply-To: <11319@nixpkgs.nixlore.dev>
References: <11319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11319#issuecomment-167245646
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does import-from-derivation mean something like follows?

```
let
  version = "38.5.0";

  hashesDeriv = stdenv.mkDerivation {
    name = "thunderbird-bin-hashes-${version}";

    src = fetchurl {
      url = "http://archive.mozilla.org/pub/thunderbird/releases/${version}/SHA512SUMS";
      sha512 = "...";
    };

    phases = "installPhase";

    installPhase =
      ''
        # generates nix expression of following form from SHA512SUMS
        # [
        #  { locale = "ar"; arch = "linux-i686"; sha512 = "..."; }
        #  ...
        # ]
      '';
  };

  sources = import ${hashesDeriv}/sources.nix;

  ...

  source = ...;

in

stdenv.mkDerivation {
  name = "thunderbird-bin-${version}";

  src = fetchurl {
    url = "http://download-installer.cdn.mozilla.net/pub/thunderbird/releases/${version}/${source.arch}/${source.locale}/thunderbird-${version}.tar.bz2";
    inherit (source) sha512;
  };

  ...
}
```

It sounds great. Commiting large list of hashes is not nice.
