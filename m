From: "3noch" <3noch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: PHP module only supports mariadb
Date: Wed, 07 Dec 2016 20:13:39 +0000
Message-ID: <20986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20986
X-GitHub-Login: 3noch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

You can see [here](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/interpreters/php/default.nix#L117) that the `php` module requires `mysql` to have a `.lib.dev` attribute. Only `mariadb` (aliased to `mysql`) has that attribute. If you use something like `mysql57`, then you don't need to use the `.lib.dev` attribute at all (just using `mysql` directly will work). But since the different mysql packages don't have the same format they are not interchangeable in this derivation.

I'd be happy to fix this but I don't know what is the best solution, as there are several options.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/20986
