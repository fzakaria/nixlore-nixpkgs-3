From: "uvNikita" <uvNikita@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ddclient: 3.8.3 -> 3.9.0
Date: Fri, 07 Dec 2018 14:20:10 +0000
Message-ID: <51487.c445246451@nixpkgs.nixlore.dev>
In-Reply-To: <51487@nixpkgs.nixlore.dev>
References: <51487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51487#issuecomment-445246451
X-GitHub-Login: uvNikita
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, the old version was failing to update cloudflare without `JSONAny`. So I added build input as suggested in the linked issue, but then I got an error regarding usage of an old API. After upgrade, I tried to remove `JSONAny` and it worked without any issues. Here is the exact packageOverride I have in my configuration:
```
      nixpkgs.config.packageOverrides = super: let self = super.pkgs; in {
        ddclient = super.ddclient.overrideAttrs (
          oldAttrs: rec {
            name = "ddclient-${version}";
            version = "3.9.0";
            src = super.fetchurl {
              url = "mirror://sourceforge/ddclient/${name}.tar.gz";
              sha256 = "0fwyhab8yga2yi1kdfkbqxa83wxhwpagmj1w1mwkg2iffh1fjjlw";
            };
            patches = [];
            buildInputs = oldAttrs.buildInputs ++ (with super.perlPackages; [ DataValidateIP ]);
          }
        );
      };
```
