From: "spacekitteh" <spacekitteh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Harden and update to use the new features in systemd-232
Date: Sat, 05 Nov 2016 13:29:01 +0000
Message-ID: <20186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20186
X-GitHub-Login: spacekitteh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Once systemd-232 is merged (#20156) and things are working, we have a bunch of tasks:

- [ ] Set defaults for services to abide by the principle of least privilege (#14645)
  - [ ] ProtectKernelModules = true;
  - [ ] ProtectSystem = "strict";
  - [ ] ProtectKernelTunables = true;
  - [ ] ProtectControlGroups = true;
  - [ ] DynamicUser = true; (#11908) Requires enabling the new nss-systemd.so module. Also means going through all current services to remove now-unrequired users.
  - [ ] NoNewPrivileges = true;
  - [ ] RestrictAddressFamilies. This takes a list of address families to whitelist, but the default should be  empty.
- [ ] RemoveIPC option to remove assigned IPC objects after service exit
- [ ] Include the two new user targets: "graphical-session.target" and "graphical-session-pre.target"
- [ ] Ensure Journald's SplitMode has been changed to "uid", as "login" is now deprecated
- [ ] Update cryptsetup/crypttab to enable enable VeraCrypt partitions

---
GitHub: https://github.com/NixOS/nixpkgs/issues/20186
