From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fsck is not run automatically for non-root filesystems
Date: Sun, 19 Aug 2018 03:23:38 +0000
Message-ID: <29139.c414100349@nixpkgs.nixlore.dev>
In-Reply-To: <29139@nixpkgs.nixlore.dev>
References: <29139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29139#issuecomment-414100349
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've dug into this a bit, and here's my theory:

in the [source code for `systemd-fsck-generator`'s `add_mount()` function](https://github.com/NixOS/systemd/blob/81d5aaac06b43fd72f5ab02734a17cbfb55d1f5b/src/fstab-generator/fstab-generator.c#L311), it calls `generator_write_fsck_deps()`.  That in turn does several checks before writing the `systemd-fsck@` lines to the unit file.  All but one of them should produce a visible log line in `journalctl`, and I've got none of those lines in my log.

The one that doesn't is [the `fsck_exists() == 0` check](https://github.com/NixOS/systemd/blob/81d5aaac06b43fd72f5ab02734a17cbfb55d1f5b/src/shared/generator.c#L108)(`log_debug("Checking was requested for %s, but fsck.%s does not exist.", what, fstype)`).

This seems like a plausible culprit because the fsck binary is only available at `/run/current-system/sw/bin/`, and the `/run/current-system` symlink is probably not yet created at the time that `systemd-fsck-generator` runs.

I further tested this by running `systemd-fsck-generator` as a normal user.  It wrote unit files to `/tmp` that did include the fsck lines:

```
$ diff -uw /run/systemd/generator/home.mount /tmp/home.mount 
--- /run/systemd/generator/home.mount   2018-08-17 21:59:37.636054441 -0400
+++ /tmp/home.mount     2018-08-18 23:12:17.088549062 -0400
@@ -4,6 +4,8 @@
 SourcePath=/etc/fstab
 Documentation=man:fstab(5) man:systemd-fstab-generator(8)
 Before=local-fs.target
+Requires=systemd-fsck@dev-disk-by\x2dlabel-nixos\x2dhome.service
+After=systemd-fsck@dev-disk-by\x2dlabel-nixos\x2dhome.service
 
 [Mount]
 Where=/home
```

I think I'll try to figure out how to turn on debug logging for `systemd-fsck-generator` in order to test this theory.
