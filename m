From: "energizah" <energizah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Add doctests for examples
Date: Sat, 02 May 2020 21:22:48 +0000
Message-ID: <86612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86612
X-GitHub-Login: energizah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sometimes the documentation examples have errors. For instance, in [`hardware.printers.ensurePrinters.*.model`](https://github.com/NixOS/nixpkgs/blob/0107ee8c322e57cdb2ebcc1c9c4286ff7db53d5c/nixos/modules/hardware/printers.nix#L87), an example refers to `lib.version.majorMinor`, but this gives an error because `lib.version` is a string (the correct attribute is `lib.versions`).

[Doctests](https://en.wikipedia.org/wiki/Doctest) are a quality-control feature that attempts to evaluate example code in documentation, to verify that the documentation is correct. Running doctests on examples can catch errors like this one, and can also ensure that examples stay up-to-date.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/86612
