From: "katyo" <katyo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Proper way to set owner of config file
Date: Thu, 10 Dec 2015 16:36:29 +0000
Message-ID: <11604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11604
X-GitHub-Login: katyo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have used a `pkgs.writeText` for generating my own config for **msmtp** utility.

When my app run it, in security reasons **msmtp** throws an error like this:

```
msmtp: /nix/store/1qncl9naf6wgm2i5v4irlnhw7sibz04r-msmtprc: must be owned by you
```

But I can't find a proper way to fix owner.

I have tried the next solution but something went wrong and actual owner is _root_ (not _www_):

``` nix
let
  fixOwner = owner: path: rec {
      inherit path;
      res = runCommand "fixOwner" { inherit owner path; } ''
        chown $owner "$path"
      '';
    }.path;
  myConf = fixOwner "www" writeText "msmtprc" ''
    ...
  '';
in
...
```

```
[kayo@nixie:~]$ ls -al /nix/store/*msmtprc*
-r--r--r-- 1 root nixbld  320 Jan  1  1970 /nix/store/1qncl9naf6wgm2i5v4irlnhw7sibz04r-msmtprc
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/11604
