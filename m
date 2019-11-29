From: "nmattia" <nmattia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vim: Configurable.nix fails with 'gdk/gdkx.h' file not found
Date: Fri, 29 Nov 2019 11:23:41 +0000
Message-ID: <47452.c559759087@nixpkgs.nixlore.dev>
In-Reply-To: <47452@nixpkgs.nixlore.dev>
References: <47452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47452#issuecomment-559759087
X-GitHub-Login: nmattia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Worked around this by disabling the GUI, works well if you don't need it:

``` nix
vim = vim_configurable.overrideAttrs (oa:
  {
    configureFlags = lib.filter
      (f: ! lib.hasPrefix "--enable-gui" f) oa.configureFlags;

  });
```
