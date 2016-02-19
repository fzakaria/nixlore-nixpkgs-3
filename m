From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Added boot.initrd.logCommands and boot.logCommands in order to log the command output from early userspace in stage-1 and stage-2
Date: Fri, 19 Feb 2016 09:35:43 +0000
Message-ID: <13119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13119
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By default these options are left as false. No interruption with existing boot even if you switch them on. You still see all userspace messages on the terminal. No extra packages are installed, stage-1 uses the pre-existing busybox tools, and stage-2 uses only coreutils and bash 4.0 features.

Uses the preexisting `/run/log` folder. I judged this folder to be best folder to use (as it is temporary and mounted in RAM). I explored seeing how I can put the logs into journald, but I realised the timing would be off, and there's no way to inject logs at a previous time into journald. At any case, users can do this easily using their own systemd script if necessary.

These 2 options when switched on will log command output to `/run/log/stage-1-init.log` and `/run/log/stage-2-init.log` respectively. They are really useful for debugging issues at early user space unattended, or when you don't have a direct terminal to access early user space, such as when using cloud instances.

The file descriptor 8 and 9 was used in `stage-1-init.sh`, these were chosen somewhat randomly, but they were not occupied file descriptors. The usage of fifo pipe is required in stage 1 because ASH doesn't support process substitution. Also resetting the file descriptors is necessary to prevent kernel panics in stage 1, and for stage 2, just to be consistent.

I tested this and it works on latest 15.09 on bare metal.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/13119
base-commit: d31f58c6889574bd2ab4b7ea3c8670d6e66f0d99
