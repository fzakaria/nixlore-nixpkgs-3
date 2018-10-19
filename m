From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cups pppd file contains invalid path to samsung printer driver after garbage collection
Date: Fri, 19 Oct 2018 10:43:18 +0000
Message-ID: <48701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48701
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My NixOS `configuration.nix` file defines:

        printing.drivers = [ pkgs.samsung-unified-linux-driver_4_01_17 ];

Now, this works fine at first, but apparently there is no reference to that printer driver anywhere in the system because after running the garbage collector, the package has disappeared from the Nix store and my printer no longer works (because the pppd file in `/etc/cups/ppd/ml-2165w.ppd` refers to a filter executable that doesn't exist.

I'm using a current version of the `nixos-unstable` channel at 32bcd72bf28.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/48701
