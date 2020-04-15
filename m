From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] PHP: Make the default package more sane [v3]
Date: Wed, 15 Apr 2020 10:23:27 +0000
Message-ID: <83896.c613953878@nixpkgs.nixlore.dev>
In-Reply-To: <83896@nixpkgs.nixlore.dev>
References: <83896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83896#issuecomment-613953878
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @chpio!

You're about right all the way there!

Composer get's it's own environments PHP, and currently on master it doesn't use the overriden php. But this should be totally doable when we get #85026 together.

With that PR you should be able to use `customPhp.packages.composer` for instance.

This isn't something that have been easily doable before in Nix to do across all packages in a convenient way, so this will be a very exciting development :-)

If you can it would be great if you can check out that PR and report back there if it works for you.

@talyz and me will probably team up and try to get that one shaped up some day as well so we can get it in.

If you want a faster workaround in the meanwhile you could make your own derivation for composer that just use your custom php since composer is only a phar anyways.

Something like this can probably work for your case:
```nix
let
  myphp = pkgs.php74; # customize here
  mycomposer = writeScriptBin "composer" ''
    #!/bin/sh
    ${myphp} ${myphp.packages.composer}/libexec/composer/composer.phar \"$@\"
  '';
in {}
```

The only thing I *know* is missing from that composer is to inject unzip into the `$PATH` in that script.
