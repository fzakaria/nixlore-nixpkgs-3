From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nixos: loader: added generic config.boot.loader.timeout option
Date: Wed, 14 Jan 2015 19:52:24 +0000
Message-ID: <5772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5772
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This adds the option `config.boot.loader.timeout` that can be used to set the timeout of grub as well as gummiboot. You can still override this setting for each specific loader by setting `config.boot.loader.grub.timeout` or `config.boot.loader.gummiboot.timeout`, but they will all use `config.boot.loader.timeout` by default.

Do note that some conversions are happening on Grub and Gummiboots side, since the value of `config.boot.loader.timeout` behaves differently from `config.boot.loader.grub.timeout` or `config.boot.loader.gummiboot.timeout`... though these two bootloaders timeout behave differently from eachother as well.

`null` is no timeout. `0` is instant booting. Any positive integer is the timeout before automatically booting in seconds. Negative integers are undefined behavior.

Lastly, I haven't touched references to `config.boot.loader.grub.timeout`, but I'd imagine most of these will need to be changed to avoid confusing behavior.

I have little experience with the Nix language, so any suggestions improving on the (nested) `if ... then ... else ...` would be appreciated.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/5772
base-commit: 26e275398e6e1e858c9b63fefd9fb87d9f8526b0
