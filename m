From: "3noch" <3noch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Improve organization of PHP ecosystem
Date: Wed, 29 Mar 2017 04:02:13 +0000
Message-ID: <24432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24432
X-GitHub-Login: 3noch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a few gripes with the current PHP system and I'd like to fix them but want to hear some feedback first:

  1. Unlike the Haskell ecosystem, so far as I know, you cannot start with a PHP version and get to a set of packages. E.g. for Haskell you can do `haskell.ghc802.<package>` to select packages that support a specific compiler. But in PHP you cannot do `php71.<package>`. Instead you must use `php71Packages`. This is annoying because you end up writing functions like `{ php, phpPackages, ... }:` when they could just be written `  { php }:`. This could be solved either by adding a `packages` attribute to `php70` and `php71`. Or it could be solved by adding a `php` attribute to the package sets which points to the actual interpreter.
  2. There is no easy way to configure a `php` on your path that has a custom `php.ini` and loads certain extensions. I'm currently using a rather primitive script to do it: https://gist.github.com/3noch/79255f8c5ec3c287b91b7484265a89a8. However, it would be very convenient for the package sets to have a `phpWithConfig` attribute resembling my example.

I'd be willing to get the ball rolling on both of these but I'm new to PHP and PHP's Nix integration so I'm all ears!

---
GitHub: https://github.com/NixOS/nixpkgs/issues/24432
