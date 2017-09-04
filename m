From: "stefano-m" <stefano-m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Upgrade comman to version 1.35 to fix CVE-2017-12865 (ConnManDo)
Date: Mon, 04 Sep 2017 10:30:40 +0000
Message-ID: <28967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28967
X-GitHub-Login: stefano-m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Discussed briefly with @fpletz on IRC

## Issue description

Quoting from http://connmando.nri-secure.co.jp/index.html

> ConnMan's DNS-proxy feature has a serious vulnerability. ConnMan 1.34 and earlier is vulnerable to a buffer overflow resulting in Denial of Service and potential Remote Code Execution. This vulnerability has enough reproducibility that it is very likely for attackers to utilize this vulnerability for targeted attacks.
>
> We discovered this vulnerability and worked closely with Intel PSIRT and as a result of that we are releasing this advisory as a collaborative effort and have named this vulnerability "ConnManDo". 

https://cve.mitre.org/cgi-bin/cvename.cgi?name=CVE-2017-12865

### Steps to reproduce
Check the available version of connman

```shell
$ nix-env -qaPs connman
-PS  nixos.connman     connman-1.33
--S  unstable.connman  connman-1.34
```

See more info about the vulnerability on http://connmando.nri-secure.co.jp/index.html

## Technical details

* System: NixOS: `17.03.1775.56da88a298 (Gorilla)`
* Nix version:  `nix-env (Nix) 1.11.13`
* Nixpkgs version: `"17.03.1775.56da88a298"`
* Sandboxing enabled: `build-use-sandbox = false`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/28967
