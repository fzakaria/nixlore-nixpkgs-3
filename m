From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Deduplicate some filterSource invocations
Date: Wed, 30 Aug 2017 00:29:23 +0000
Message-ID: <28722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28722
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This version should have more conventional regexes that work across many platforms and regex engines. This is an issue because up until Nix 1.11, Nix called out to the libc regex matcher, which behaved differently on Darwin and Linux. And in Nix 1.12, we're moving to std::regex which will also behave differently here.

And yes, I do actually (want to) evaluate make-disk-image.nix on Darwin ;)

cc @dezgeg who added the original `filterSource` invocation here and @grahamc who helped with the regex untangling

---
GitHub: https://github.com/NixOS/nixpkgs/pull/28722
base-commit: d4b0883ad26d4bf57e70ef17c0f78e7b43a6a174
