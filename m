From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixpkgs error (infinite recursion) with libressl override
Date: Tue, 15 Aug 2017 17:48:16 +0000
Message-ID: <28302.c322538375@nixpkgs.nixlore.dev>
In-Reply-To: <28302@nixpkgs.nixlore.dev>
References: <28302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28302#issuecomment-322538375
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
packageOverrides = super: let self = {
  libressl = super.libressl.override { fetchurl = super.fetchurlBoot; };

  openssl = self.libressl;
}; in self;
```
Then `nix-build '<nixpkgs>' -A openssl` works as expected on my end, fwiw. Perhaps there is a similar cycle elsewhere (I know `nghttp2` also needs a similar work-around). Other than that I've never had to do anything else to achieve a pure libressl package set ... but I've not built nixos systems from it.
