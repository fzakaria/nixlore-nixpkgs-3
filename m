From: "nspin" <nspin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nativeBuildInputs gives non native dependencies when used with overrides in all-packages.nix
Date: Wed, 11 Sep 2019 10:30:11 +0000
Message-ID: <49526.c530321845@nixpkgs.nixlore.dev>
In-Reply-To: <49526@nixpkgs.nixlore.dev>
References: <49526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49526#issuecomment-530321845
X-GitHub-Login: nspin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For now, is it alright to use explicit references to `__splicedPackages` in `all-packages.nix`, taking care to avoid double splicing? For example:
```
talloc = callPackage ../development/libraries/talloc {
  python = __splicedPackages.python2;
};
```
