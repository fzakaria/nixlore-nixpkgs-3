From: "viric" <viric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Broken swraid boot/shutdown sequence
Date: Wed, 04 May 2016 19:26:30 +0000
Message-ID: <15226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15226
X-GitHub-Login: viric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to affect every NixOS with swraid since 15.09. Both lvm raid and mdraid.

Symptoms:
RAID work at a performance much slower than usual on writing.
A good test is that of postgresql/bin/pg_test_fsync, and see fsync/s results. The first write(8k)-fsync() loop test will show over 100fsync/s on normal spindisks (ext4-over-raid1), and will show below 15fsync/s on that degraded performance (I have 3,5fsync/s on one disk for that test).

Moreover, the kernel log will contain a message like this in your boot:

```
[    1.768469] md: md127 in immediate safe mode
[    1.769362] md: md126 in immediate safe mode
```

See the lines in the swraid nixos test from hydra for 15.09: https://hydra.nixos.org/build/27544644/log/raw and for 16.03: https://hydra.nixos.org/build/35228170

This "immediate safe mode" seems to be for _shutdown_, writing metadata at every data write (some "sync" mode), for cases when the RAID cannot be stopped easily on shutdown (like rootfs). I read about this in this blog post from 2012: http://neil.brown.name/blog/20120615073245
Why we have this state set at boot, I don't know.

I have been requesting help from LVM developers (lvm raid) on this regard: https://bugzilla.redhat.com/show_bug.cgi?id=1332221

Solution:
1) It seems that our shutdown does not deactivate the arrays. It seems that it should, or at least _activate_ that "immediate safe mode".
2) (LVM) I've also been told that running a broad "vgchange -ay" (for lvm raids) on boot is not a safe thing to do, that we should only enable the minimum set of LVs for boot "lvchange -ay rootvg/rootlv", and leave the rest for systemd (stage 2).

Once a LV (lvm raid) has been started in such mode and runs slow, it can be made fast again by deactivating it (lvchange -an) and activating it again (lvchange -ay). That requires umounting, if it holds a fs, of course.

For what I could google, only NixOS is affected by these "immediate safe mode" messages a boot. So we have to improve all this.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/15226
