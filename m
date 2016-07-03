From: "falsifian" <falsifian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: referencing /dev/disk/by-partuuid/... in postBootCommands hangs after systemd updated from 220 to 225
Date: Sun, 03 Jul 2016 03:20:58 +0000
Message-ID: <16460.c230133076@nixpkgs.nixlore.dev>
In-Reply-To: <16460@nixpkgs.nixlore.dev>
References: <16460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16460#issuecomment-230133076
X-GitHub-Login: falsifian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Progress: if I replace `/dev/disk/by-partuuid/...` with `/dev/sda4`, the system boots. This is not a great solution, since my computer is fickle about which disk is `sda` and which is `sdb`. Ideally it would be possible to access `/dev/disk/by-partuuid/...` in `postBootCommands`.

I guess `/dev/disk/by-partuuid/...` is not initialized early enough for it to work in postBootCommands (it works fine after boot).

I don't know enough about the `/dev` filesystem to immediately understand why a systemd update would cause this. I hope to dig into it more at some point, but if anyone has ideas, I'm all ears :-)
