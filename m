From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vulkan and vulkan-headers are out of sync
Date: Mon, 02 Sep 2019 05:33:29 +0000
Message-ID: <67919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67919
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just updated `nixos-unstable` to the latest version (7d5375ebf4) and now I get this error message:

> /nix/store/hbc48phphkhkxgjdkxps9sgim2c2n6fr-nixos-19.09pre191505.7d5375ebf4c/ni
xos/pkgs/development/libraries/vulkan-loader/default.nix

The corresponding code reads:

~~~
assert version == vulkan-headers.version;
~~~

It appears those two packages have gotten out of sync?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/67919
