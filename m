From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nixos: robustness of device mounts
Date: Sun, 06 Apr 2014 16:54:28 +0000
Message-ID: <1858.c39673368@nixpkgs.nixlore.dev>
In-Reply-To: <1858@nixpkgs.nixlore.dev>
References: <1858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1858#issuecomment-39673368
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A bit of an orthogonal suggestion, but: to avoid problems due to device renaming, shouldn't nixos-generate-config generate the filesystem config by UUID (as in the output of `blkid`)? Sometimes filesystems don't have labels, and it's also possible to have two filesystems with the same label, but it's much more unlikely that they both have the same UUID.

If I'm not mistaken, I think mounting by UUID is what Ubuntu does as well...
