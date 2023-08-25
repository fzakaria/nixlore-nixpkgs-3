From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Plymouth does not show password prompt with encrypted root
Date: Fri, 25 Aug 2023 14:56:47 +0000
Message-ID: <26722.c1693500074@nixpkgs.nixlore.dev>
In-Reply-To: <26722@nixpkgs.nixlore.dev>
References: <26722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26722#issuecomment-1693500074
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closing this as completed. For future readers, LUKS+Plymouth works if you set `boot.initrd.systemd.enable = true`. This enables the systemd initrd, which replaces the older script-based stage 1 initrd.

See https://github.com/NixOS/nixpkgs/issues/44965 for a similar issue about ZFS+Plymouth.
