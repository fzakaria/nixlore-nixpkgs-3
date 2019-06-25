From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: rpc.statd runs as root - it shouldn't
Date: Tue, 25 Jun 2019 02:41:11 +0000
Message-ID: <63756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63756
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Because ```/var/lib/nfs``` is owned by ```root```, ```rpc.statd``` doesn't drop privileges on start.

### Steps to reproduce

we should probably do what redhat does:

1. Create a "rpcuser"
2. Use a systemd-tmpfiles fragment to set ownership of ```/var/lib/nfs``` to our newly created user

---
GitHub: https://github.com/NixOS/nixpkgs/issues/63756
