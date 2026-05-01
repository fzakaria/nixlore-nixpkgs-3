From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Figure out and clean up fsck and auto-resizing options
Date: Fri, 01 May 2026 01:25:02 +0000
Message-ID: <39934.c4357271909@nixpkgs.nixlore.dev>
In-Reply-To: <39934@nixpkgs.nixlore.dev>
References: <39934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39934#issuecomment-4357271909
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Resolved by the current architecture: `boot.growPartition` (partition layer) and `fileSystems.<mp>.autoResize` -> `x-systemd.growfs` (filesystem layer) are now distinct, and `stage-1-init.sh` no longer carries any resize logic, so the duplicate-mechanism / double-fsck issues from 2018 don't apply. `boot.initrd.systemd.repart.enable` covers the newer systemd path. Closing as stale.
