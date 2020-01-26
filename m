From: "snicket2100" <snicket2100@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Declarative printer configuration fails if printer unavailable
Date: Sun, 26 Jan 2020 12:40:13 +0000
Message-ID: <78535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/78535
X-GitHub-Login: snicket2100
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

Declarative printer management via `hardware.printers.ensurePrinters` is a great feature, the problem is that whenever I rebuild my configuration with my network printer not being available (switched off, or me being on a different network), `ensure-printers.service` fails.

```
[...]
warning: the following units failed: ensure-printers.service

● ensure-printers.service - Ensure NixOS-configured CUPS printers
   Loaded: loaded (/nix/store/xsigwnz8cxj4hcvkvl8344kxsgdpxfgn-unit-ensure-printers.service/ensure-printers.service; enabled; vendor preset: enabled)
   Active: failed (Result: exit-code) since Sun 2020-01-26 13:32:19 CET; 19ms ago
  Process: 14791 ExecStart=/nix/store/hkmgwdqx0768gdkilk510zfmx6qd5q1v-unit-script-ensure-printers-start (code=exited, status=1/FAILURE)
 Main PID: 14791 (code=exited, status=1/FAILURE)
       IP: 112B in, 464B out
      CPU: 10ms

Jan 26 13:31:49 xxx systemd[1]: Starting Ensure NixOS-configured CUPS printers...
Jan 26 13:32:19 xxx hkmgwdqx0768gdkilk510zfmx6qd5q1v-unit-script-ensure-printers-start[14791]: lpadmin: Unable to connect to "192.168.111.111:631": Operation now in progress
Jan 26 13:32:19 xxx systemd[1]: ensure-printers.service: Main process exited, code=exited, status=1/FAILURE
Jan 26 13:32:19 xxx systemd[1]: ensure-printers.service: Failed with result 'exit-code'.
Jan 26 13:32:19 xxx systemd[1]: Failed to start Ensure NixOS-configured CUPS printers.
Jan 26 13:32:19 xxx systemd[1]: ensure-printers.service: Consumed 10ms CPU time, received 112B IP traffic, sent 464B IP traffic.
warning: error(s) occurred while switching to the new configuration
```

A clear and concise description of what the bug is.

**To Reproduce**
Steps to reproduce the behavior:
1. Add a network printer to `hardware.printers.ensurePrinters`.
2. Make sure the printer is *not* available.
3. Run `nixos-rebuild`.
4. See the error as above.

**Expected behavior**

It would be nice if `ensure-printers.service` was able to add/modify printers ignoring network connectivity errors. Unfortunately I couldn't find any option of `lpadmin` which would allow that :/

**Metadata**

```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.13, NixOS, 20.03.git.4dbdc31 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.2`
 - channels(root): `"nixos-20.03pre210300.05626cc86b8"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/78535
