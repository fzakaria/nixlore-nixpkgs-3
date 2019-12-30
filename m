From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: useOSProber fails to detect (LVM-installed) OSes
Date: Mon, 30 Dec 2019 14:21:35 +0000
Message-ID: <76690.c569691646@nixpkgs.nixlore.dev>
In-Reply-To: <76690@nixpkgs.nixlore.dev>
References: <76690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76690#issuecomment-569691646
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah sorry, you wrote it does detect it.
Can you check that the expected configuration is present in /boot/grub/grub.cfg ?
Can you check that the expected configuration is output to the systemd-journal ? `journalctl | grep -C 50  "BEGIN /etc/grub.d/30_os-prober"`
