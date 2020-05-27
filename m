From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/systemd|filesystems: mount and evacuate /sys/fs/pstore using systemd-pstore
Date: Wed, 27 May 2020 21:21:19 +0000
Message-ID: <85073.c634947480@nixpkgs.nixlore.dev>
In-Reply-To: <85073@nixpkgs.nixlore.dev>
References: <85073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85073#issuecomment-634947480
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For some reason the dmsg's cleaned up by this are not showing up in the journal but only in `/var/lib/systemd/pstore`; which is the one configuration that's supposedly impossible according to [the man page](https://www.freedesktop.org/software/systemd/man/pstore.conf.html).
My current assumption is that upstream is broken somehow, and be it only in not reporting an error when it fails to write to the journal.
