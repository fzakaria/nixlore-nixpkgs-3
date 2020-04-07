From: "immae" <immae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Several issues in ACME certificates
Date: Tue, 07 Apr 2020 17:26:13 +0000
Message-ID: <84633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84633
X-GitHub-Login: immae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

This issue aggregates one "old" and several new issues with ACME in 20.03 and unstable. Since some of them are dependent on each other to be of concern, I write them all in the same issue.
- [x] https://github.com/NixOS/nixpkgs/issues/84409
- [x] Due to the "RemainAfterExit" flag in service configuration, the acme-foo service is only ran once after boot or when the service derivation is modified during deployment. This defeats the purpose of the corresponding timer since it will not restart an already-started service. (see `man systemd.timer ` for confirmation about this point, or check systemd logs after one day to confirm that the service was indeed never restarted)
- [x] The postRun script for acme is alway run when acme is started, i.e. every day according to the timer. Previous version of the postRun script was only launched when there was an effective change in the certificate (which is the sensible action I think).
  Due to the previous issue, the bug is currently not apparent when the timer triggers (every day), only when the service derivation is changed.
- [ ] when we change the domains list, it doesn’t regenerate the certificate (It might be due to the fact that the script runs `lego renew || lego run` where "run" would be the one to run when the list changes)

Poke: @aanderse @arianvp @Mic92 @m1cr0man @emilazy @flokli since you were concerned with the previous issue about acme.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/84633
