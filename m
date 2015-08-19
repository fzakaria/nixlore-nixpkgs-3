From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Separate derivation for haskell tests?
Date: Wed, 19 Aug 2015 21:22:51 +0000
Message-ID: <9281.c132789854@nixpkgs.nixlore.dev>
In-Reply-To: <9281@nixpkgs.nixlore.dev>
References: <9281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9281#issuecomment-132789854
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ryantrinkle,

> My main concern here is that some test suites are very slow, so even if I might want to run the tests eventually, I don't want development to be blocked waiting for them. I thought that might be implemented by providing a ".checked" attribute on each Haskell derivation.

Would the following overrides work for you?

```
{
  packageOverrides = super: let self = super.pkgs; in {

    haskellPackages = self.haskellPackages.override {
      overrides = self: super: {
        mkDerivation = args: super.mkDerivation (args // { doCheck = false; });
      };
    };

    haskellPackages_checked = super.haskellPackages;

  };
}
```
