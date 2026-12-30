From: "dmfrpro" <dmfrpro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] WIP: Implement automatic DTB selection on boot
Date: Wed, 30 Dec 2026 23:57:09 +0000
Message-ID: <608396.c8238638721@nixpkgs.nixlore.dev>
In-Reply-To: <608396@nixpkgs.nixlore.dev>
References: <608396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608396#issuecomment-8238638721
X-GitHub-Login: dmfrpro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yet another iteration of researching on how to do this better (continuing https://github.com/NixOS/nixpkgs/pull/396334 and https://github.com/NixOS/nixpkgs/pull/439700)

It seems that

1. Stubble is the only suitable approach in case we want secureboot support with automatic dtb discovery (but maybe fedora's approach would be better - i'm not sure, this needs to be discussed)
2. Future ARM devices will (perhaps) implement ACPI fully but it will take years
3. We need to implement helpers in limine bootloader

On the first iteration i think lanzaboote PR with the same functionality will be enough (today I got TPM2 working and will start trying secureboot on my machine), then merging this stuff to nixpkgs as limine gets dtb-dir support

Worth mentioning https://github.com/NixOS/nixpkgs/pull/595228 - if we get automatic DTB discovery, packages which may require setting `hardware.deviceTree.name` may break -  also I'd ask for help here
