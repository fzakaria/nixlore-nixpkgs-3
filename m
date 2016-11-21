From: "joepie91" <joepie91@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Jekyll does not include redcarpet
Date: Mon, 21 Nov 2016 18:53:03 +0000
Message-ID: <20617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20617
X-GitHub-Login: joepie91
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I'm currently attempting to build a site that uses the `redcarpet` gem for Markdown handling, and it's failing to build with the following error:

```
  Dependency Error: Yikes! It looks like you don't have redcarpet or one of its dependencies installed. In order to use Jekyll as currently configured, you'll need to install this gem. The full error message from Ruby is: 'cannot load such file -- redcarpet' If you run into trouble, you can find helpful resources at http://jekyllrb.com/help/! 
  Conversion error: Jekyll::Converters::Markdown encountered an error while converting '_posts/2015-05-29-adios-hola.markdown':
                    redcarpet
             ERROR: YOUR SITE COULD NOT BE BUILT:
                    ------------------------------------
                    redcarpet
```

The offending line in the Jekyll configuration is the following:

```
markdown: redcarpet
```

It appears that the `redcarpet` dependency is missing, and there appears to be no way to specify it for Jekyll from within my `configuration.nix`.

### Steps to reproduce

1. Install Jekyll from nixpkgs.
2. Clone https://github.com/lizardhq/lizardhq-website.git
3. Run `jekyll build` in the repository

## Technical details

* System: 16.03.1337.c1c0484 (Emu)
* Nix version: nix-env (Nix) 1.11.4
* Nixpkgs version: 16.03.1337.c1c0484

---
GitHub: https://github.com/NixOS/nixpkgs/issues/20617
