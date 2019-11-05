From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PSA: systemd in initramfs
Date: Tue, 05 Nov 2019 21:13:59 +0000
Message-ID: <72401.c550022711@nixpkgs.nixlore.dev>
In-Reply-To: <72401@nixpkgs.nixlore.dev>
References: <72401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72401#issuecomment-550022711
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually from further reading the specs of `systemd.volatile` it  does something slightly different than I thought seems slightly useless in the NixOS usecase :'(  as it assumes `/usr` is where the system resides 

> directory, with only /usr mounted into it from the configured root file system, in read-only mode. This way the system operates in fully stateless mode, with all configuration and state reset at boot and lost at shutdown, as /etc and /var will be served from the (initially unpopulated) volatile memory file system.

Anyhow, we can for sure set up mount rules in `initrd` that mount `/sysroot` as a tmpfs and copies the contents from the ISO. I don't think it's much work
