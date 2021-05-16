From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/systemd|filesystems: mount and evacuate /sys/fs/pstore using systemd-pstore
Date: Sun, 16 May 2021 17:04:54 +0000
Message-ID: <85073.c841845364@nixpkgs.nixlore.dev>
In-Reply-To: <85073@nixpkgs.nixlore.dev>
References: <85073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85073#issuecomment-841845364
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tested this and it will indeed produce some red log noise on systems without the `pstore` module, and while it could theoretically be avoided with some service hacking I think it's OK for now since it's a nonstandard configuration. On systems where a pstore backend isn't available no failure will be recorded.

This PR is ready to merge.
