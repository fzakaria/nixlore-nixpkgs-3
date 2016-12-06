From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: security.hideProcessInformation prevents systemctl reboot issued by a regular user from working
Date: Tue, 06 Dec 2016 23:47:14 +0000
Message-ID: <20948.c265310559@nixpkgs.nixlore.dev>
In-Reply-To: <20948@nixpkgs.nixlore.dev>
References: <20948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20948#issuecomment-265310559
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I looked at the implementation of hidepid in the kernel. The logic does not take superuser into account; the task must be in the designated proc gid or have the `sys_ptrace` capability to access process information owned by other users. systemd-logind lacks that capability. (It would have worked out if we didn't use a designated proc group, it'd default to 0). The other problem you noted has to do with polkit arbitration, which is also broken.
