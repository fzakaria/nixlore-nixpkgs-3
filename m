From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Do not kill udev during boot
Date: Thu, 10 May 2018 13:49:26 +0000
Message-ID: <40230.c388058705@nixpkgs.nixlore.dev>
In-Reply-To: <40230@nixpkgs.nixlore.dev>
References: <40230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40230#issuecomment-388058705
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would think the udev blkid race could be avoided by wrapping certain parts in `udevadm control --stop-exec-queue` and `udevadm control --start-exec-queue` as was proposed in the scylladb thread (and in fact would be the only way to fix the similar races that sometimes happen in NixOS installer tests).
