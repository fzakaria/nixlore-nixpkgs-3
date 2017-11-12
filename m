From: "mdorman" <mdorman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacs: pdf-tools binary server no longer installed
Date: Sun, 12 Nov 2017 13:46:28 +0000
Message-ID: <28468.c343738405@nixpkgs.nixlore.dev>
In-Reply-To: <28468@nixpkgs.nixlore.dev>
References: <28468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28468#issuecomment-343738405
X-GitHub-Login: mdorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I use an overlay that contains my emacs configuration.  A cut-down version of this overlay looks like:
```
self: super:
{
  myEmacsWithPackages = super.emacsPackagesNg.emacsWithPackages (emacsSelf: (with emacsSelf;
  [
    pdf-tools
    use-package
  ]));
  pdfEmacs = super.buildEnv (with self; {
    name = "pdfEmacs";
    paths = [
      myEmacsWithPackages
    ];
  });
}
```
If I remove my normal emacs install, and then do:
```
nix-env --file ~/src/nixpkgs --install --keep-going --no-build-output pdfEmacs
```
I get an emacs that loads `.pdf` files just fine.
