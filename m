From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nixos: tarsnap - allow and document concurrent backups
Date: Thu, 07 Jan 2016 10:55:26 +0000
Message-ID: <12202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12202
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have multiple separate archives I want to backup concurrently. Needless to say, I can't right now.

Tarsnap locks the cachedir during backup, meaning if you specify
multiple backups with a shared cache that might overlap (for example,
one backup may take an hour), secondary backups will fail. This isn't
very nice behavior for the obvious reasons.

This splits the cache dirs for each archive appropriately. Note that
this will require a rebuild of your archive caches (although if you were
only using one archive for your whole system, you can just move the
directory).

However, you also must use a separate key (generated via `tarsnap-keygen`) for each archive. So this also extends each archive to have support for specifying individual keys.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/12202
base-commit: 48e66c39257526a94986ea24c1baa2b7e00835ee
