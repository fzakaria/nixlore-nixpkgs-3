From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: apache httpd/PHP: `time.timeZone` setting, regression from 17.03 to 17.09
Date: Sun, 22 Oct 2017 21:46:10 +0000
Message-ID: <30700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30700
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The [new setting for `time.timeZone` allowing `null`](https://github.com/NixOS/nixpkgs/pull/26608/files) is causing issues with the default configuration for PHP, which is always using that config, even though now it can be null.

### Questions

I want to know:

1. What would be the best fix, with NixOS philosophy:

     * Not adding the setting to php.ini when timeZone is null (with optionalString)
     * Defaulting to "UTC" string in php.ini configuration  (how?)
     * asserting timeZone in httpd module (probably not)

    I can and want to write the PR for this.

2. Will it then be possible to merge in 17.09?

3. Why isn't that test ran for release/channel updates? It is listed in `nixos/release.nix`.

### Steps to reproduce

We're lucky, there are tests in `nixpkgs` that are affected.

Assuming `<nixpkgs>` on 17.09 (8fefa85f5cc95a99c78776fdfb971deff3592cab).
```
nix-build '<nixpkgs/nixos/tests/wordpress.nix>'
error: cannot coerce null to a string, at /etc/nixos/nixpkgs/nixos/modules/services/web-servers/apache-httpd/default.nix:676:7
(use ‘--show-trace’ to show detailed location information)
```
[The problematic line](https://github.com/NixOS/nixpkgs/blob/17.09/nixos/modules/services/web-servers/apache-httpd/default.nix#L681)

The wordpress test is not setting a timezone, thus using the now default `null`. The php configuration wants a timezone.

Testing on 17.03, the test is successful.

The problem is not specific to wordpress, anything enabling PHP on machines/containers without timezone specifically set will face the issue.

## Technical details

* System: NixOS: `17.09`
* Nix version: nix-env (Nix) 1.11.15
* Nixpkgs version: @ 2231575a7ddd768fbce7d8f0c75926e5f1ee5c95, verified with 8fefa85f5cc95a99c78776fdfb971deff3592cab
* Sandboxing enabled: yes

---
GitHub: https://github.com/NixOS/nixpkgs/issues/30700
