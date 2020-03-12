From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nixos/opendkim: Deprecate configFile in favor of settings option
Date: Thu, 12 Mar 2020 03:16:46 +0000
Message-ID: <82379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82379
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Because https://github.com/NixOS/nixpkgs/pull/75584 still takes some work and I saw https://github.com/NixOS/nixpkgs/pull/78126, I decided to implement the `settings` concept from NixOS/rfcs#42 for opendkim. This makes everything much nicer, especially for third-party code like [nixos-mailserver](https://gitlab.com/simple-nixos-mailserver/nixos-mailserver) (for which I will submit a PR to make it compatible with the changes here).

Unfortunately I found no backwards compatible way to keep `configFile` working, so I just removed it, which also simplifies the module a lot, and in addition allows other modules to read values from `settings` (which wouldn't always be possible with a `configFile` option).

I have yet to test this properly.

Removes the need for https://github.com/NixOS/nixpkgs/pull/78126 and closes https://github.com/NixOS/nixpkgs/issues/27260

Ping @aanderse @qknight @abbradar @brprice @Valodim

###### Things done

- [ ] Tested it

---
GitHub: https://github.com/NixOS/nixpkgs/pull/82379
base-commit: ede6944f4f4b8e6e363a3fcf37b3b8ef4c873783
