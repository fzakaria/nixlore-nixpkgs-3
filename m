From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] Various (hopefully) small changes
Date: Wed, 07 Jan 2015 11:38:49 +0000
Message-ID: <5619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5619
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some random well-tested and useful changes.

zsh change is about being more humane to disk drives (especially SSDs).

I debugged this by running

```
echo 1 > /sys/kernel/debug/tracing/events/jbd2/jbd2_run_stats/enable
echo 1 > /sys/kernel/debug/tracing/events/ext4/ext4_journal_start/enable
... (and similarly for other file systems)
cat /sys/kernel/debug/tracing/trace_pipe
```

on a server and then waiting a day without doing anything disk intensive on the machine.

Linux and Sylpheed are about enabling missing features.

Qastools is by request from a colleague.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/5619
base-commit: 4bbfa27e5c00339c49d51e61aa00e9086932e362
