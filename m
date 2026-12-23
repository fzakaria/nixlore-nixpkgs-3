From: "beviu" <beviu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/udisks2: mountOnMedia is a data nuking hazard
Date: Wed, 23 Dec 2026 06:40:53 +0000
Message-ID: <606253.c7982581576@nixpkgs.nixlore.dev>
In-Reply-To: <606253@nixpkgs.nixlore.dev>
References: <606253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/606253#issuecomment-7982581576
X-GitHub-Login: beviu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Fast forward a few years and I'm trying out bcachefs by migrating away from my existing BTRFS setup and it specifically states that it does not support mounting the same filesystem multiple times nor is the subvolume mounting Pability merged as of now (23/12/2026).

Off topic, about that: it supports mounting the same FS multiple times and if you use the `mount` command or anything that uses it (e.g. fstab or `boot.fileSystems`), you can use the `X-mount.subdir=` option to mount a subdirectory (can be a sub volume).
