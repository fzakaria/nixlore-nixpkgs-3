From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Use machinectl shell for nixos-container run/root-login instead of nsenter+su
Date: Mon, 02 Oct 2017 17:52:17 +0000
Message-ID: <18825.c333611986@nixpkgs.nixlore.dev>
In-Reply-To: <18825@nixpkgs.nixlore.dev>
References: <18825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18825#issuecomment-333611986
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, because they are connected to the same pseudo tty. Some tools rely having access to `/dev/pts/<character_device_of_stdout/stdin>` (I am looking at you gnupg 😈) and break, if you not connect them with a pty. This is why every container implementation exposes a output of container processes via a pty (lxc, docker, systemd-nspawn, rkt). I also forked of nsenter for the same reason support pseudo ttys: https://github.com/Mic92/nsattach
