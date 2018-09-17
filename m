From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Installer tests don't show segfaults since the transition to nix 2.0 and nixos-enter
Date: Mon, 17 Sep 2018 04:34:05 +0000
Message-ID: <46763.c421888561@nixpkgs.nixlore.dev>
In-Reply-To: <46763@nixpkgs.nixlore.dev>
References: <46763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46763#issuecomment-421888561
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, I'm probably wrong somewhat? With the alternative *grub1 with fixes but not all of them applied* (when verifying they're all needed) I had segfaults show up on an up-to-date 18.09 checkout on the grub1 installer test.

This is leaving me more confused, and probably makes my previous assumptions partially wrong, if not outright wrong.

Using the fix from #46769, but leaving the gcc6 stdenv out, you can reproduce working segfaults where the previous tests did not :confused:.
```
machine# [  191.601821] show_signal_msg: 145 callbacks suppressed
machine# [  191.601823] grub[29753]: segfault at f38 ip 000000000804983c sp 00000000f7a1a000 error 6 in grub[8048000+2a000]
machine# /nix/store/3z26g0jvcsk7s9nrlri88jk9ash1fbhv-grub-0.97-73/sbin/grub-install: line 386:   167 Segmentation fault      $grub_shell --batch $no_floppy --device-map=$device_map  > $log_file <<EOF
machine# quit
machine# EOF
machine#
machine# /nix/store/3z26g0jvcsk7s9nrlri88jk9ash1fbhv-grub-0.97-73/sbin/grub-install: line 468: grub-probe: command not found
machine# [  191.716081] grub[29832]: segfault at f38 ip 000000000804983c sp 00000000f79aa000 error 6 in grub[8048000+2a000]
machine# /nix/store/3z26g0jvcsk7s9nrlri88jk9ash1fbhv-grub-0.97-73/sbin/grub-install: line 474:   246 Segmentation fault      $grub_shell --batch $no_floppy --device-map=$device_map  > $log_file <<EOF
machine# dump ${root_drive}${tmp} ${img_file}
machine# quit
machine# EOF
machine#
```
