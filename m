From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Could we have fetchurl save files which do not match the checksum?
Date: Thu, 25 Jun 2015 00:17:10 +0000
Message-ID: <8493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8493
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It should still definitely fail as it does now if the checksum is wrong as well as print both checksums, but it would be good if we could avoid re-downloading the file after correcting the checksum.

I'm not implement this feature but I do find myself downloading the same (large) files two, sometimes three times.

nix-prefetch-url is good but not convenient when used in conjunction with fetchFromGitHub and not exactly practical when changing a large number of files.

One downside is genuinely corrupted files would end up in the store but they would eventually get garbage collected so I don't think that's a big deal.

Thoughts?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/8493
