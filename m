From: "makefu" <makefu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wvdial segmentation fault
Date: Thu, 17 Nov 2016 17:23:50 +0000
Message-ID: <20344.c261310800@nixpkgs.nixlore.dev>
In-Reply-To: <20344@nixpkgs.nixlore.dev>
References: <20344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20344#issuecomment-261310800
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

wow, it indeed seems that issues with wvdial are very persistent _and_ changing :) 

@FPtje fyi, this is how i am using wvdial to this date:

``` nix
let
  nixpkgs-1509 = import (pkgs.fetchFromGitHub {
    owner = "NixOS"; repo = "nixpkgs-channels";
    rev = "91371c2bb6e20fc0df7a812332d99c38b21a2bda";
    sha256 = "1as1i0j9d2n3iap9b471y4x01561r2s3vmjc5281qinirlr4al73";
  }) {};
  wvdial = nixpkgs-1509.wvdial; # https://github.com/NixOS/nixpkgs/issues/16113
 in {   
  systemd.services.umts.serviceConfig = {
        Type = "simple";
        Restart = "always";
        RestartSec = "10s";
        ExecStart = "${wvdial}/bin/wvdial -n";
    };
}
```

I really hope somebody is able to fix this so i can remove this crude workaround :thumbs:
