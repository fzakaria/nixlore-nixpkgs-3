From: "fuzzy-id" <fuzzy-id@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: rngd: Fails to start with "can't open any entropy source"
Date: Tue, 14 Nov 2017 06:09:07 +0000
Message-ID: <31648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31648
X-GitHub-Login: fuzzy-id
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

`rngd` does not start on my system since the latest update.
```
● rngd.service - Hardware RNG Entropy Gatherer Daemon
   Loaded: loaded (/nix/store/wad7xz5kk8kc1c0sgc8852pr8821ah68-unit-rngd.service/rngd.service; linked; vendor preset: enabled)
   Active: failed (Result: exit-code) since Tue 2017-11-14 06:51:52 CET; 14min ago
  Process: 740 ExecStart=/nix/store/74xsgizq0d7x6c0cl0p7y34ngwihxiji-rng-tools-5/sbin/rngd -f -v (code=exited, status=1/FAILURE)
 Main PID: 740 (code=exited, status=1/FAILURE)

Nov 14 06:51:51 bahru systemd[1]: Started Hardware RNG Entropy Gatherer Daemon.
Nov 14 06:51:51 bahru rngd[740]: Unable to open file: /dev/tpm0
Nov 14 06:51:51 bahru rngd[740]: can't open any entropy source
Nov 14 06:51:51 bahru rngd[740]: Maybe RNG device modules are not loaded
Nov 14 06:51:52 bahru systemd[1]: rngd.service: Main process exited, code=exited, status=1/FAILURE
Nov 14 06:51:52 bahru systemd[1]: rngd.service: Unit entered failed state.
Nov 14 06:51:52 bahru systemd[1]: rngd.service: Failed with result 'exit-code'.
```
### Steps to reproduce

Nothing special, just reboot.

## Technical details

* System: `17.09.2055.c19136c4c9`
* Nix version: `1.11.15`
* Nixpkgs version: `17.09.2055.c19136c4c9`
* Sandboxing enabled: yes

---
GitHub: https://github.com/NixOS/nixpkgs/issues/31648
