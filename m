From: "mdorman" <mdorman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: Fix typo `fixed-points` to `fixedPoints`
Date: Wed, 11 Jul 2018 23:06:20 +0000
Message-ID: <43387.c404337831@nixpkgs.nixlore.dev>
In-Reply-To: <43387@nixpkgs.nixlore.dev>
References: <43387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43387#issuecomment-404337831
X-GitHub-Login: mdorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have an overlay that I've reduced to:

```
self: super:

{
  testEmacsPackageSet = super.emacsPackagesNg.overrideScope (emacsSuper: emacsSelf: {
    magit = emacsSelf.melpaStablePackages.magit;
  });
  testEmacsPackages = self.testEmacsPackageSet.emacsWithPackages (emacsSelf: (with emacsSelf;
  [
    magit
  ]));
  testEmacsTools = super.buildEnv (with self; {
    name = "testEmacsTools";
    paths = [
      testEmacsPackages
    ];
  });
}
```
and when I try to install it I get:
```
/var/nixup/nixpkgs $ nix-env --file /var/nixup/nixpkgs --install --no-build-output --dry-run --attr testEmacsTools
(dry run; not doing anything)
installing 'testEmacsTools'
error: attribute 'fixed-points' missing, at /var/nixup/nixpkgs/lib/customisation.nix:205:14
(use '--show-trace' to show detailed location information)
```
