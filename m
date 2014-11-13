From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Staging is unmergeable
Date: Thu, 13 Nov 2014 08:44:40 +0000
Message-ID: <4781.c62858722@nixpkgs.nixlore.dev>
In-Reply-To: <4781@nixpkgs.nixlore.dev>
References: <4781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4781#issuecomment-62858722
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat not really. Most of tests also passed before. The problem is the installer. I've merged staging into master locally and the installer tests hang on shutdown because they cannot umount the iso:

```
machine# [  308.300879] systemd[1]: Stopping Remote File Systems.
machine# [  308.302528] systemd[1]: Stopped target Remote File Systems.
machine# [  308.303895] systemd[1]: iso.mount mount process exited, code=exited status=32
machine# [  308.305260] systemd[1]: Failed unmounting /iso.
machine# [  308.306320] systemd[1]: nix-store.mount mount process exited, code=exited status=32
machine# [  308.307533] systemd[1]: Failed unmounting /nix/store.
machine# [  308.308550] systemd[1]: Stopped Load/Save Random Seed.
machine# [  308.309546] systemd[1]: Stopped Update UTMP about System Boot/Shutdown.
machine# [  308.310622] systemd[1]: Starting Unmount All Filesystems.
machine# [  308.312210] systemd[1]: Reached target Unmount All Filesystems.
machine# [  308.313300] systemd[1]: Stopping Local File Systems (Pre).
machine# [  308.314399] systemd[1]: Stopped target Local File Systems (Pre).
machine# [  308.317624] systemd[1]: Stopping Remount Root and Kernel File Systems...
machine# [  308.322787] systemd[1]: Stopped Remount Root and Kernel File Systems.
machine# [  308.330416] systemd[1]: Stopping Create Static Device Nodes in /dev...
machine# [  308.336352] systemd[1]: Stopped Create Static Device Nodes in /dev.[  308.339857] s
ystemd-shutdown[1]: Sending SIGTERM to remaining processes...
```

@edolstra recently fixed another issue with /dev/root, but there's still some other issue left to be fixed.
