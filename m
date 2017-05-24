From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: With mlocate normal users cannot access /var/cache
Date: Wed, 24 May 2017 09:50:15 +0000
Message-ID: <26052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26052
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

After switching from the default locate package to `mlocate`, normal users cannot access `/var/cache` anymore:

```
$ locate vertical-dark-opaque.tint2rc
locate: can not open `/var/cache/locatedb': Permission denied

$ ls -l /var | grep cache
drwxr-x---  4 root mlocate 4096 May 21 12:01 cache
```

My `configuration.nix` has the following:
``` nix
  services.locate = {
    enable = true;
    prunePaths = [ "/tmp" "/var/cache" "/var/lock" "/var/run" "/var/spool" ];
    interval = "hourly";
    locate = pkgs.mlocate;
  };
```

## Technical details

* System: `17.09pre107265.0afb6d789c (Hummingbird)`
* Nix version: `nix-env (Nix) 1.11.9`
* Nixpkgs version: `"17.09pre107265.0afb6d789c"`
* Sandboxing enabled: `build-use-sandbox = false`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/26052
