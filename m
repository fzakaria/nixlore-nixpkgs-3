From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Noisy user profile changes, Use of uninitialized value $prevPriority
Date: Fri, 22 Jan 2016 12:20:45 +0000
Message-ID: <12541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12541
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Every time my user profile is changing I get these noisy outputs:
```
$ nix-env -e wget
uninstalling ‘wget-1.17.1’
building path(s) ‘/nix/store/lym3m4paws2bk4ljjyzqvmkz1cbl6gv2-user-environment’
Use of uninitialized value $prevPriority in numeric eq (==) at /nix/store/jjgyvh88yw37gg5ad5lj1z0qdv31d7jy-buildenv.pl line 79.
Use of uninitialized value $prevPriority in numeric lt (<) at /nix/store/jjgyvh88yw37gg5ad5lj1z0qdv31d7jy-buildenv.pl line 83.
Use of uninitialized value $prevPriority in numeric eq (==) at /nix/store/jjgyvh88yw37gg5ad5lj1z0qdv31d7jy-buildenv.pl line 79.
Use of uninitialized value $prevPriority in numeric lt (<) at /nix/store/jjgyvh88yw37gg5ad5lj1z0qdv31d7jy-buildenv.pl line 83.
Use of uninitialized value $prevPriority in numeric eq (==) at /nix/store/jjgyvh88yw37gg5ad5lj1z0qdv31d7jy-buildenv.pl line 79.
Use of uninitialized value $prevPriority in numeric lt (<) at /nix/store/jjgyvh88yw37gg5ad5lj1z0qdv31d7jy-buildenv.pl line 83.
Use of uninitialized value $prevPriority in numeric eq (==) at /nix/store/jjgyvh88yw37gg5ad5lj1z0qdv31d7jy-buildenv.pl line 79.
Use of uninitialized value $prevPriority in numeric lt (<) at /nix/store/jjgyvh88yw37gg5ad5lj1z0qdv31d7jy-buildenv.pl line 83.
Use of uninitialized value $prevPriority in numeric eq (==) at /nix/store/jjgyvh88yw37gg5ad5lj1z0qdv31d7jy-buildenv.pl line 79.
Use of uninitialized value $prevPriority in numeric lt (<) at /nix/store/jjgyvh88yw37gg5ad5lj1z0qdv31d7jy-buildenv.pl line 83.
Use of uninitialized value $prevPriority in numeric eq (==) at /nix/store/jjgyvh88yw37gg5ad5lj1z0qdv31d7jy-buildenv.pl line 79.
Use of uninitialized value $prevPriority in numeric lt (<) at /nix/store/jjgyvh88yw37gg5ad5lj1z0qdv31d7jy-buildenv.pl line 83.
Use of uninitialized value $prevPriority in numeric eq (==) at /nix/store/jjgyvh88yw37gg5ad5lj1z0qdv31d7jy-buildenv.pl line 79.
Use of uninitialized value $prevPriority in numeric lt (<) at /nix/store/jjgyvh88yw37gg5ad5lj1z0qdv31d7jy-buildenv.pl line 83.
created 4674 symlinks in user environment
```
This has been going on for a couple of months now, upgrading trough versions. I remember that at some point I set some priorities because of conflicting Gemfile.lock files between packages.

My theory is that I set a priority on a package that doesn't exist anymore. I couldn't find where the list of priorities is stored so that I could flush it.
- Platform: Darwin
- Nix channel: nixpkgs-unstable, nixpkgs-16.03pre75757.4ac1987
- Nix version: "nix-env (Nix) 1.10"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/12541
