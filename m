From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] postfix: make 2.11 the default, nixos: update postfix config for 2.11
Date: Wed, 07 Jan 2015 15:47:39 +0000
Message-ID: <5627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5627
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Forked out from https://github.com/NixOS/nixpkgs/pull/5619#discussion-diff-22583008

This change is about being more humane to disk drives (especially SSDs). I have been using this for more than a month both with default and custom postfix configs and there have been no changes/problems whatsoever, except it stopped raping my SSDs.

I'd say this is a rather critical fix since the previous postfix raped one of my disks to death.

I debugged this by running

```
echo 1 > /sys/kernel/debug/tracing/events/jbd2/jbd2_run_stats/enable
echo 1 > /sys/kernel/debug/tracing/events/ext4/ext4_journal_start/enable
... (and similarly for other file systems)
cat /sys/kernel/debug/tracing/trace_pipe
```

on a server and then waiting a day without doing anything disk intensive on the machine.
After applying these and https://github.com/NixOS/nixpkgs/pull/5619 changes only ntpd generates writes in idle. Would be nice if someone could fix that.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/5627
base-commit: 4bbfa27e5c00339c49d51e61aa00e9086932e362
