From: "florianjacob" <florianjacob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: update mariadb to 10.2
Date: Sun, 28 May 2017 20:43:06 +0000
Message-ID: <26194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26194
X-GitHub-Login: florianjacob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I noticed mariadb is still on 10.1 because the `ALTER USER` command was not present. 10.2.6 is the current stable release.

Just updating the version and hash leads to this, though:
```
patching script interpreter paths in /nix/store/s34qz0rmdpbfdi0zj3pbqmi0w98snl48-mariadb-client-10.2.6
cycle detected in the references of ‘/nix/store/ljzyb4gfy5878zfgczz3n8v4r7bxj1d5-mariadb-client-10.2.6-bin’
```

An Arch Linux mailinglist post for the switch to 10.2.6 said this, maybe that's the cause, but I don't know whether that's Arch Linux-specific:

> The main change is the library rename from `libmysqlclient.so` to `libmariadb.so`.

@vcunat, maybe you know what's going on here?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/26194
