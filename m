From: "reardencode" <reardencode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Tarsnap systemd service requires a read key in addition to a write key
Date: Sat, 17 Nov 2018 15:44:34 +0000
Message-ID: <50510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50510
X-GitHub-Login: reardencode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
The service tries to do a fsck on first run, which means it requires that the host have a read key. A recommended tarsnap installation would not have the read key installed on the host to be backed up.

## Technical details
The configuration for Tarsnap should allow the optional configuration of a read-key to enable fsck, and if it's not set, fsck should be disabled. Also, fsck should not be performed on firstrun unless there are cache files already in the directory.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/50510
