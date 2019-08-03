From: "baracoder" <baracoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fwupd: wrap programs needed in PATH
Date: Sat, 03 Aug 2019 11:41:43 +0000
Message-ID: <65825.c517918282@nixpkgs.nixlore.dev>
In-Reply-To: <65825@nixpkgs.nixlore.dev>
References: <65825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65825#issuecomment-517918282
X-GitHub-Login: baracoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've checked out this branch and performed a rebuild switch, unfortunately fwupd does fail with segmentation fault
```
● fwupd.service - Firmware update daemon
   Loaded: loaded (/nix/store/25fnylavzacwnzi4d1p91rf7hgvp6dgd-fwupd-1.2.8/lib/systemd/system/fwupd.service; linked; vendor preset: enabled)
   Active: failed (Result: signal) since Sat 2019-08-03 13:39:11 CEST; 16s ago
     Docs: https://fwupd.org/
  Process: 13705 ExecStart=/nix/store/25fnylavzacwnzi4d1p91rf7hgvp6dgd-fwupd-1.2.8/libexec/fwupd/fwupd (code=killed, signal=SEGV)
 Main PID: 13705 (code=killed, signal=SEGV)

Aug 03 13:39:11 hex systemd[1]: Starting Firmware update daemon...
Aug 03 13:39:11 hex systemd[1]: fwupd.service: Main process exited, code=killed, status=11/SEGV
Aug 03 13:39:11 hex systemd[1]: fwupd.service: Failed with result 'signal'.
Aug 03 13:39:11 hex systemd[1]: Failed to start Firmware update daemon.

```
