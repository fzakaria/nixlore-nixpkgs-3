From: "Qubasa" <Qubasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nextcloud acme bot doesn't work
Date: Wed, 10 Apr 2019 22:44:22 +0000
Message-ID: <59288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59288
X-GitHub-Login: Qubasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
The acme bot doesn't work with the nextcloud service . The reason is the nginx rule defined here:
https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/web-apps/nextcloud.nix#L434
It denys access to all folders prefixed with a dot. And it is a rule that has a higher binding value even if it comes after the other rules because of the ~ ^ at the beginning of the rule.
You could fix the rule in nextcloud or make the default rule of the acme bot get prefixed with ~ ^ which I think is better.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/59288
