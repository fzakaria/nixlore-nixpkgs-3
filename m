From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Link to libraries through absolute paths?
Date: Fri, 10 May 2019 08:36:28 +0000
Message-ID: <24844.c491208394@nixpkgs.nixlore.dev>
In-Reply-To: <24844@nixpkgs.nixlore.dev>
References: <24844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24844#issuecomment-491208394
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lheckemann Another disadvantage is that it might end up being quite expensive in terms of disk space. Symlinks are not free, depending on the file system each symlink might well take 4 KiB. With Nix these symlink trees really add up, e.g. the `systemPaths` in NixOS can easily consume a few gigabytes.

It could also lead to more I/O at runtime, perhaps exceeding the speedup from reducing the number of file lookups.
