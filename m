From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: add option for silent boot
Date: Tue, 15 Aug 2023 05:37:00 +0000
Message-ID: <32555.c1678449487@nixpkgs.nixlore.dev>
In-Reply-To: <32555@nixpkgs.nixlore.dev>
References: <32555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32555#issuecomment-1678449487
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> if I want those lines still being output/logged in case they're needed after the fact for troubleshooting or research or diagnosis or anything

Good news, they are!

 - https://github.com/NixOS/nixpkgs/blob/2501addf2d61a3052128659883fee33435edd669/nixos/modules/system/boot/stage-1-init.sh#L163-L178

You should be able to see them with e.g. `journalctl -b` somewhere after `Run /init as init process`, since it's part of the `dmesg` output by being redirected to `kmsg`.

I believe that with the new systemd-based stage-1, it will also log to the journal, through a different mechanism [citation needed].
