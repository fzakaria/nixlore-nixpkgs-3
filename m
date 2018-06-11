From: "cawilliamson" <cawilliamson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: openzwave - fails to compile due to hardening
Date: Mon, 11 Jun 2018 22:02:42 +0000
Message-ID: <41865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41865
X-GitHub-Login: cawilliamson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

openzwave currently fails to install with NixOS 18.09 hardening defaults.

To resolve this I created a overrideAttrs config for it:

`openzwave = super.openzwave.overrideAttrs (oldAttrs: {
  hardeningDisable = [ "format" ];
}`

Thinking this should likely be added to the package.

### Steps to reproduce

Attempt to install openzwave with hardening turned on (default) and the compile will fail.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/41865
