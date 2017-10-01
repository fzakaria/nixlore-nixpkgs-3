From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: hydra service fails to start in NixOS 17.09
Date: Sun, 01 Oct 2017 21:30:54 +0000
Message-ID: <30004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30004
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

System log shows:

```
hydra-init[2819]: DBIx::Class::Storage::DBI::catch {...} (): DBI Connection failed: DBI connect('dbname=hydra;user=hydra;','',...) failed: FATAL:  role "hydra" does not exist at /nix/store/dvwfc8dphiam30ahx5ii49yryi0fvdps-hydra-perl-deps/lib/perl5/site_perl/5.24.2/DBIx/Class/Storage/DBI.pm line 1517. at /nix/store/nvvgaiihyfib911zzspsxh65271m5aj6-hydra-2017-09-14/bin/.hydra-init-wrapped line 12
```

The service starts fine in NixOS 17.03, but not in 17.09.

### Steps to reproduce
Enable hydra service (```services.hydra.enable = true;```) and activate with ```nixos-rebuild switch```.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/30004
