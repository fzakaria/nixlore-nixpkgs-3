From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: spamassassin service fails
Date: Tue, 01 May 2018 22:47:22 +0000
Message-ID: <39842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39842
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The services `spamassassin` and `sa-update` are failing to start on my NixOS unstable system.

The service is enabled in `configuration.nix`:
```
  services.spamassassin.enable = true;
```

And the status of the services are:
```
$ systemctl status spamd
● spamd.service - Spam Assassin Server
   Loaded: loaded (/nix/store/s4l1wvi5n7n8z1szs8b3b1x8b7s4dfjy-unit-spamd.service/spamd.service; enabled; vendor preset: enabled)
   Active: failed (Result: exit-code) since Tue 2018-05-01 17:23:59 -03; 2h 15min ago
  Process: 1028 ExecStartPre=/nix/store/7wsjbg58vm2ff5f7cyvblkkywiisf324-unit-script/bin/spamd-pre-start (code=exited, status=4)

May 01 17:22:42 romildo systemd[1]: Starting Spam Assassin Server...
May 01 17:22:42 romildo spamd-pre-start[1028]: Recreating '/var/lib/spamasassin' with creating '3.004001' (or similar) and 'sa-update-keys'
May 01 17:22:42 romildo su[1065]: Successful su for spamd by root
May 01 17:22:42 romildo su[1065]: pam_unix(su:session): session opened for user spamd by (uid=0)
May 01 17:23:59 romildo spamd-pre-start[1028]: channel: no 'mirrors.updates.spamassassin.org' record found, channel failed
May 01 17:23:59 romildo spamd-pre-start[1028]: sa-update execution error
May 01 17:23:59 romildo systemd[1]: spamd.service: Control process exited, code=exited status=4
May 01 17:23:59 romildo systemd[1]: spamd.service: Failed with result 'exit-code'.
May 01 17:23:59 romildo systemd[1]: Failed to start Spam Assassin Server.

$ systemctl status sa-update
● sa-update.service
   Loaded: loaded (/nix/store/hxcby29dhvaiqc9cql8winrh3avswqzr-unit-sa-update.service/sa-update.service; linked; vendor preset: enabled)
   Active: failed (Result: exit-code) since Tue 2018-05-01 17:23:54 -03; 2h 16min ago
  Process: 843 ExecStart=/nix/store/gwwbvv7q0qkwla6dhym0y3kfm6v0b9df-unit-script/bin/sa-update-start (code=exited, status=4)
 Main PID: 843 (code=exited, status=4)

May 01 17:22:34 romildo systemd[1]: Started sa-update.service.
May 01 17:22:34 romildo su[847]: Successful su for spamd by root
May 01 17:22:34 romildo su[847]: pam_unix(su:session): session opened for user spamd by (uid=0)
May 01 17:23:54 romildo sa-update-start[843]: channel: no 'mirrors.updates.spamassassin.org' record found, channel failed
May 01 17:23:54 romildo su[847]: pam_unix(su:session): session closed for user spamd
May 01 17:23:54 romildo sa-update-start[843]: sa-update execution error
May 01 17:23:54 romildo systemd[1]: sa-update.service: Main process exited, code=exited, status=4/NOPERMISSION
May 01 17:23:54 romildo systemd[1]: sa-update.service: Failed with result 'exit-code'.
```

cc @peti @qknight 

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.16.5, NixOS, 18.09pre138687.1b1be29bf82 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0.1`
 - channels(root): `"nixos-18.09pre138687.1b1be29bf82"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/39842
