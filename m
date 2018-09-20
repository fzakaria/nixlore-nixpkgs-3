From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/tests/ferm: disable dhcpcd
Date: Thu, 20 Sep 2018 23:30:18 +0000
Message-ID: <47077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47077
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

The test failed in one [recent run on Hydra](https://hydra.nixos.org/build/81774547).

The only notable difference in the logs compared to successful runs is that dhcpcd changed ipv6 default routing on the client just when it tried to contact the server via ipv6. I could not reproduce the failure locally and it's hard to tell from the logs whether this really was the cause.

But since this test uses static IP addresses anyway, it doesn't need dhcpcd, so let's disable it and eliminate this potential cause of non-deterministic failure.

cc @Mic92 

###### Things done

- [x] NixOS test passes locally on x86_64-linux and i686-linux.

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/47077
base-commit: 85f60cbeb0a6ff14248f291a21047459cd6f6890
