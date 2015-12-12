From: "sorokin" <sorokin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: long boot time on NixOS 15.09
Date: Sat, 12 Dec 2015 13:12:43 +0000
Message-ID: <11650.c164148760@nixpkgs.nixlore.dev>
In-Reply-To: <11650@nixpkgs.nixlore.dev>
References: <11650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11650#issuecomment-164148760
X-GitHub-Login: sorokin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried selecting GRUB 1 as a boot loader. But nixos-rebuild reported a few SIGSEGVs. I haven't tried booting with GRUB 1 after that.
```
/nix/store/r8q3b5n574578sw6jbp2m85i9hjjallz-grub-0.97-patch-1.12/sbin/grub-install: line 337: 15936 Segmentation fault      $grub_shell --batch $no_floppy --device-map=$device_map  > $log_file <<EOF
quit
EOF

/nix/store/r8q3b5n574578sw6jbp2m85i9hjjallz-grub-0.97-patch-1.12/sbin/grub-install: line 411: 16006 Segmentation fault      $grub_shell --batch $no_floppy --device-map=$device_map  > $log_file <<EOF
dump ${root_drive}${tmp} ${img_file}
quit
EOF

cmp: /tmp/grub-install.img.15930: No such file or directory
/nix/store/r8q3b5n574578sw6jbp2m85i9hjjallz-grub-0.97-patch-1.12/sbin/grub-install: line 411: 16011 Segmentation fault      $grub_shell --batch $no_floppy --device-map=$device_map  > $log_file <<EOF
dump ${root_drive}${tmp} ${img_file}
quit
EOF

cmp: /tmp/grub-install.img.15930: No such file or directory
/nix/store/r8q3b5n574578sw6jbp2m85i9hjjallz-grub-0.97-patch-1.12/sbin/grub-install: line 411: 16016 Segmentation fault      $grub_shell --batch $no_floppy --device-map=$device_map  > $log_file <<EOF
dump ${root_drive}${tmp} ${img_file}
quit
EOF
```
