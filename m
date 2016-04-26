From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Add some simple package checks
Date: Tue, 26 Apr 2016 12:53:11 +0000
Message-ID: <15004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15004
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Many packages contain `pkg-config` spec files that can reference external libraries, and anything that appears in `Libs.private` in there should probably be in the package's `propagatedBuildInputs`. That seems like something we could check at build time to avoid future pain.

Similarly, many packages provide headers that themselves include headers from their dependencies. Those dependencies should also probably show up in `propagatedBuildInputs`.

There are probably other examples of this within the individual language ecosystems.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/15004
