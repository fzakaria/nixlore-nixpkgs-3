From: "roedals" <roedals@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: useOSProber fails to detect (LVM-installed) OSes
Date: Mon, 30 Dec 2019 14:53:56 +0000
Message-ID: <76690.c569700282@nixpkgs.nixlore.dev>
In-Reply-To: <76690@nixpkgs.nixlore.dev>
References: <76690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76690#issuecomment-569700282
X-GitHub-Login: roedals
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Ubuntu is not mentioned in grub.cfg. GitHub doesn't let me attach the file, so [here](https://gist.github.com/jakobrs/538da12704ff5311f7c859cd9011b347) it is as a gist. There's nothing interesting in it though.
- `journalctl`'s output is also in [the same gist](https://gist.github.com/jakobrs/538da12704ff5311f7c859cd9011b347).
- Output of `linux-boot-prober`:
  ```
  /dev/mapper/vgubuntu-root:/dev/mapper/vgubuntu-root:Ubuntu:/boot/vmlinuz-5.3.0-24-generic:/boot/initrd.img-5.3.0-24-generic:root=/dev/mapper/vgubuntu-root ro quiet splash $vt_handoff
  /dev/mapper/vgubuntu-root:/dev/mapper/vgubuntu-root:Ubuntu, with Linux 5.3.0-24-generic:/boot/vmlinuz-5.3.0-24-generic:/boot/initrd.img-5.3.0-24-generic:root=/dev/mapper/vgubuntu-root ro quiet splash $vt_handoff
  /dev/mapper/vgubuntu-root:/dev/mapper/vgubuntu-root:Ubuntu, with Linux 5.3.0-24-generic (recovery mode):/boot/vmlinuz-5.3.0-24-generic:/boot/initrd.img-5.3.0-24-generic:root=/dev/mapper/vgubuntu-root ro recovery nomodeset
  /dev/mapper/vgubuntu-root:/dev/mapper/vgubuntu-root:Ubuntu, with Linux 5.3.0-23-generic:/boot/vmlinuz-5.3.0-23-generic:/boot/initrd.img-5.3.0-23-generic:root=/dev/mapper/vgubuntu-root ro quiet splash $vt_handoff
  /dev/mapper/vgubuntu-root:/dev/mapper/vgubuntu-root:Ubuntu, with Linux 5.3.0-23-generic (recovery mode):/boot/vmlinuz-5.3.0-23-generic:/boot/initrd.img-5.3.0-23-generic:root=/dev/mapper/vgubuntu-root ro recovery nomodeset
  ```
