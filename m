From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Prometheus service test fails
Date: Tue, 20 Dec 2016 20:44:15 +0000
Message-ID: <21316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21316
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
```
$ cd nixos/tests
$ nix-build nixos/tests/prometheus.nix 
error: The option `services.prometheus.scrapeConfigs.[definition 1-entry 1].target_groups' defined in `<unknown-file>' does not exist.
(use ‘--show-trace’ to show detailed location information)
```
There must be something wrong with the "target_groups" option.

Background: I was trying to setup a Prometheus instance. I struggled a bit with the Nix options (just wanted to paste some Yaml from a tutorial...), then got the Nix syntax mostly working but struggled with the missing "target_groups" option. Then I found there was even a test for this service, and that test fails :-)

## Technical details

* System: NixOS 17.03pre
* Nix version: 1.11.4
* Nixpkgs version: 5ed1aee3af6ce80c63e534fc26d7ee611d4ca50d (master as of today)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/21316
