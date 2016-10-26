From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: We have a ton of db versions
Date: Wed, 26 Oct 2016 15:09:30 +0000
Message-ID: <19897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19897
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the current situation in all-packages.nix: 

``` nix
{
  db = db5;
  db4 = db48;
  db44 = callPackage ../development/libraries/db/db-4.4.nix { };
  db45 = callPackage ../development/libraries/db/db-4.5.nix { };
  db47 = callPackage ../development/libraries/db/db-4.7.nix { };
  db48 = callPackage ../development/libraries/db/db-4.8.nix { };
  db5 = db53;
  db53 = callPackage ../development/libraries/db/db-5.3.nix { };
  db6 = db60;
  db60 = callPackage ../development/libraries/db/db-6.0.nix { };
}
```

Do we really need all those versions of 4.x? The curmudgeon in me wants to get rid of all `db4` versions and only leave 5 and 6. But if we can't get rid of all 4.x, can we at least kill all but 4.8?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/19897
