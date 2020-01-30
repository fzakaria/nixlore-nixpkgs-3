From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] knot-resolver: 4.3.0 -> 5.0.0 -> 5.0.1
Date: Thu, 30 Jan 2020 09:57:01 +0000
Message-ID: <78628.c580175889@nixpkgs.nixlore.dev>
In-Reply-To: <78628@nixpkgs.nixlore.dev>
References: <78628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78628#issuecomment-580175889
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, let me remove that option.

By the way, larger deployments want to have cache in tmpfs to reduce the I/O load (and persistence across reboots isn't a big deal), and we/upstream recommend to mount a separate tmpfs on the cache directory instead of relocating it.  Perhaps I'll add a simple NixOS option for this later, though I haven't yet looked into whether to do this via systemd features or plain `filesystems."/var/cache/knot-resolver"`.
