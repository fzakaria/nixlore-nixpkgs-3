From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services.btrfs.autoScrub: running scrub prevents system shutdown
Date: Sat, 01 Feb 2020 16:39:44 +0000
Message-ID: <79017.c581046779@nixpkgs.nixlore.dev>
In-Reply-To: <79017@nixpkgs.nixlore.dev>
References: <79017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79017#issuecomment-581046779
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This will also need a `RemainAfterExit=true`

`btrfs scrub start` fires of a `kthread` iirc, and then exit immediately, so there is nothing to `systemctl stop` as the oneshot exists immediately and then gets removed from systemd memory.


So to get this to work we need:
```
ExecStart=btrfs scrub start -B $dev
RemainAfterExit=true
ExecStop=btrfs scrub cancel -B $dev
```
