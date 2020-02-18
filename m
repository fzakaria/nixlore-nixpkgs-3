From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Don't replace /etc in fhs-userenv
Date: Tue, 18 Feb 2020 17:29:35 +0000
Message-ID: <80457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80457
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

buildFHSUserEnv currently replaces /etc, selectively symlinking over some files from the host /etc into the chroot.

This means some things will be missing - which is inconvenient when using buildFHSUserEnv to spin up an interactive nix-shell.

This PR is not yet for merging at this point, but for testing and discussing whether doing this (either by default or somehow as an option) makes sense at all.

It *seems* to work for me ;)

/cc @abbradar looks like you have a lot of background about this part of the system ;)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/80457
base-commit: 0eb33b0485b6a681aebdc99ce3c169c6faac1158
