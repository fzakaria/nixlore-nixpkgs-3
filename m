From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellPackages.Spock marked as broken
Date: Fri, 28 Feb 2020 01:03:18 +0000
Message-ID: <81205.c592256986@nixpkgs.nixlore.dev>
In-Reply-To: <81205@nixpkgs.nixlore.dev>
References: <81205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81205#issuecomment-592256986
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Spock is unmaintained and has been broken for at least two stackage LTS releases, there's not much NixOS can do about this. See this issue: https://github.com/agrafix/Spock/issues/149.

If you *really* need it you can override the package to use the (never released) 0.13.0.2 version.
I recovered from a backup the override I used until last year and converted it to a (modern) overlay. I haven't tested it but it should still work:
```nix
super: self: {

haskellPackages = super.haskellPackages.override {
  overrides = hself: hsuper: with self.haskell.lib; {
    # Remove unecessary constraint
    superbuffer = overrideCabal hsuper.superbuffer (drv: {
      postPatch = "sed -i 's#QuickCheck < 2.10#QuickCheck < 2.13#' superbuffer.cabal";
      broken = false;
    });

    # Force update on LTS 13.2
    Spock = overrideCabal hsuper.Spock (drv: {
      version = "0.13.0.2";
      src = "${self.fetchFromGitHub {
        owner  = "agrafix";
        repo   = "Spock";
        rev    = "1ba2ac810321eacdf11fc99eed1c0a83e14e79d0";
        sha256 = "0b4yacnz25392bb6mlp5binj4kzrxn4gqa5vwg9l937ijp4g4kk8";
      }}/Spock";
      broken = false;
    });
    Spock-core = overrideCabal hsuper.Spock-core (drv: {
      version = "0.13.0.2";
      src = "${self.fetchFromGitHub {
        owner  = "agrafix";
        repo   = "Spock";
        rev    = "1ba2ac810321eacdf11fc99eed1c0a83e14e79d0";
        sha256 = "0b4yacnz25392bb6mlp5binj4kzrxn4gqa5vwg9l937ijp4g4kk8";
      }}/Spock-core";
      broken = false;
    });
  };
};

}
```
Btw, if you're starting a new project give servant a try.
