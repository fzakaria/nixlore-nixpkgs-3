From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Enabling plymouth hides ZFS password prompt
Date: Fri, 25 Aug 2023 14:57:11 +0000
Message-ID: <44965.c1693500592@nixpkgs.nixlore.dev>
In-Reply-To: <44965@nixpkgs.nixlore.dev>
References: <44965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44965#issuecomment-1693500592
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closing this as completed. For future readers, ZFS+Plymouth works if you set `boot.initrd.systemd.enable = true`. This enables the systemd initrd, which replaces the older script-based stage 1 initrd.

See https://github.com/NixOS/nixpkgs/issues/26722 for a similar issue about LUKS+Plymouth.
