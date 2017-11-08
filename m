From: "pasqui23" <pasqui23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: networking.nameservers use only the first nameserver on the list
Date: Wed, 08 Nov 2017 22:17:26 +0000
Message-ID: <31412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31412
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Given in `configuration.nix` the following entry:

```
networking.nameservers=[
    "2a00:6d40:0060:6a7f::0001" "2001:470:8388:2:20e:2eff:fe63:d4a9"
    "82.196.9.45" "52.174.55.168"
  ];
```

When 52.174.55.168 was down the dns query did not use 82.196.9.45 as backup server,even through this server was working

### Steps to reproduce

1. set `networking.nameservers` to a pair ` [non_working_dns working_dns] `
2. `nixos-rebuild switch`
3. try and fail to do any kind of dns query

## Technical details

* System:18.03pre119292.cfafd6f5a8 (Impala)
* Nix version: nix-env (Nix) 1.12pre5663_c7af84ce
* Nixpkgs version:18.03pre119292.cfafd6f5a8
* Sandboxing enabled: true

---
GitHub: https://github.com/NixOS/nixpkgs/issues/31412
