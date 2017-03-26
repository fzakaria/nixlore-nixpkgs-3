From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] cadviser: add storageDriverPasswordFile option
Date: Sun, 26 Mar 2017 00:04:00 +0000
Message-ID: <24341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24341
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This gives users the option of storing the `storageDriverPassword` outside the world-readable Nix store.

This is part of https://github.com/NixOS/nixpkgs/issues/24288.

@offlinehacker I tested if the module evaluates without problems.  I haven't tested the actual service yet. Would you be able to do that?

One concern I have is if the `secret` in `-storage_driver_password secret` will show up in `top`/`htop`/`ps`/ etc. since it's passed as a command line argument. Will `cadvisor` do The Right Thing and remove the secret from its command line?

Ideally we request the cadviser developers to add a `-storage_driver_password_file` option.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/24341
base-commit: 79f9544eca8659bad4e48c31accf62f69521fb86
