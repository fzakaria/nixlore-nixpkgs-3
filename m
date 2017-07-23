From: "nkpart" <nkpart@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Curl fails with a connection error when running nixos-install
Date: Sun, 23 Jul 2017 13:22:37 +0000
Message-ID: <27581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27581
X-GitHub-Login: nkpart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When doing an initial install using `nixos-install`, or installing a large number of packages at a time (such as turning on a KDE desktop), the package install fails after printing: `curl: (7) Couldn't connect to server`. It doesn't fail on the first package, but happens some minutes into the process.

### Steps to reproduce

I think this is probably due to some throttling as it appears only after a couple of minutes of successful downloads during the install process. Once it fails to download something, it then fails on the same download for a period of time. After waiting 5-10 minutes, the download completes successfully. However, the error does return after another minute or 2. If I run `nixos-install` or `nixos-rebuild switch` again and again, I'm able to successfully install/upgrade.

I realise this has been discussed in #14874, however if I'm seeing the same problem it certainly hasn't been resolved.

There are currently no issues reported on https://status.aws.amazon.com/.

## Technical details

* System: (NixOS: 17.03)
* Nix version: 1.11.11
* Nixpkgs version: 17.03.1556.4d1e1d07f9
* Sandboxing enabled: no

---
GitHub: https://github.com/NixOS/nixpkgs/issues/27581
