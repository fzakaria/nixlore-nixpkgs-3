From: "Pleune" <Pleune@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] iodine service: add client mode implimentation
Date: Sat, 26 Mar 2016 16:16:30 +0000
Message-ID: <14222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14222
X-GitHub-Login: Pleune
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

##### Description

I noticed that the `services.iodined.client` does nothing other than throw an assert under invalid conditions. This is my attempt at adding functionality to the above. However, this has ended up leading to much more than just enabling the option. Old server configurations will continue to work under the name `services.iodined` by rename. However the new configuration lives in `services.iodine`.
###### Server config

A single server can be configured with `services.iodine.server`. It uses the same configuration as the old `services.iodined`.
###### Client config

Any number of clients can now be configured with `services.iodine.clients.*`. They use a very similar configuration as the server. A service called iodine-_name_.service is started for every configuration in place of the astrix above.
##### Tests
- [x] Tested using sandboxing (`nix-build --option build-use-chroot true` or [nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS)
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [ ] Linux

I have tested both the client and server functionality on my computers running NixOS

---
GitHub: https://github.com/NixOS/nixpkgs/pull/14222
base-commit: 32b7b0009f168cb7e020d297c2f336ef352e9ec1
