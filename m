From: "coretemp" <coretemp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: datadog 5: dd-agent.service runs without enough privileges to get disk metrics
Date: Tue, 01 May 2018 13:32:35 +0000
Message-ID: <39811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39811
X-GitHub-Login: coretemp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
```
systemctl status dd-agent.service | grep -o "dd.collector.*tracing" | head -n 1
dd.collector | checks.disk(disk.py:106) | Unable to get disk metrics for /sys/kernel/debug/tracing: [Errno 13] Permission denied: '/sys/kernel/debug/tracing
```
Expected output: 
Empty

This holds for master, 18.03, and 17.09.

Possible solution is to run process as a different user (e.g. root, but there are many environments in which this is not desirable).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/39811
