From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mdmonitor failing with no option to configure it
Date: Wed, 15 Apr 2020 16:56:02 +0000
Message-ID: <85311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85311
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
After deploying a recent version of nixpkgs master to a machine I  was alerted by my monitoring that the service `mdmonitor.service` is now failing.

The  journal of the failing service:
```
Mar 11 01:00:48 bertha systemd[1]: Starting MD array monitor...
Mar 11 01:00:48 bertha systemd[486]: mdmonitor.service: Executable /usr/lib/mdadm/mdadm_env.sh missing, skipping: No such file or directory
Mar 11 01:00:48 bertha systemd[1]: Started MD array monitor.
Mar 11 01:00:48 bertha mdadm[488]: mdadm: No mail address or alert command - not monitoring.
Mar 11 01:00:48 bertha systemd[1]: mdmonitor.service: Main process exited, code=exited, status=1/FAILURE
Mar 11 01:00:48 bertha systemd[1]: mdmonitor.service: Failed with result 'exit-code'.
```

This seems to have been introduced by b9b27912ce1 (cc @abbradar).

It seems like all systems that have an mdraid device will see this error

**To Reproduce**
Steps to reproduce the behavior:
1. deploy a recent version of NixOS based on nixpkgs master to a machine with a linux raid (mdadm, …)
2. reboot
3. `systemctl status mdmonitor.service`

**Expected behavior**
The service should not be started when it wasn't properly configured.


**Notify maintainers**

@Ekleog  (mdraid maintainer)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/85311
