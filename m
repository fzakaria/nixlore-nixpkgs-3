From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Plugin specification for postgres service
Date: Sat, 10 Dec 2016 12:03:27 +0000
Message-ID: <21042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21042
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Currently, to add additional plugins to postgres you have to do this:
```
      services.postgresql = {
        enable = true;
        package = pkgs.postgresql95;
        extraPlugins = [ (pkgs.pg_repack.override { postgresql = pkgs.postgresql95; }) ];
      };
```

More user-friendly would be to make overriding implicit or reference to plugins as `with pkgs.postgresql95.plugins; [ pg_repack ]`.

## Technical details

* System: nixos-16.09

---
GitHub: https://github.com/NixOS/nixpkgs/issues/21042
