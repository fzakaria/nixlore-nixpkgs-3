From: "Thesola10" <Thesola10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: live kernel patching using kexec
Date: Tue, 12 Sep 2023 16:50:40 +0000
Message-ID: <10726.c1716095331@nixpkgs.nixlore.dev>
In-Reply-To: <10726@nixpkgs.nixlore.dev>
References: <10726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10726#issuecomment-1716095331
X-GitHub-Login: Thesola10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

systemd/systemd#258 having been closed this early is not very nice, because no matter how I look at the problem, it's got to be a `systemd` issue, not a NixOS issue. After all, the easiest way to reconcile running services with `systemd`'s internal view of them... is for `systemd` itself to manage reloading.

The situation does however look suspiciously similar to `systemctl daemon-reload`, where `systemd` has to restart itself underneath a running system. I wonder if it is possible to modify this operation to dump and restore `systemd`'s understanding of the system after restoring the process tree using CRI-U. As long as CRI-U is capable of leaving restored processes in a stopped (frozen) state, we can then invoke `systemd` and have a unit fire `CONT` at everything else once our new init is ready. Remains to see how `systemd` might react to literally everything else being stopped.
