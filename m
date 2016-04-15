From: "mguentner" <mguentner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mysql: mysql postStart fails if initialScript and/or initialDatabases take too long
Date: Fri, 15 Apr 2016 16:48:52 +0000
Message-ID: <14730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14730
X-GitHub-Login: mguentner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

`modules/services/databases/mysql.nix` provides the options `initialDatabases`
and `initialScript` to initialize mysql installations with application specific data.
Both options are being executed within the `postStart` script by systemd.
If this takes too long, systemd will kill mysql and mark `mysql.service` as failed
due to a timeout:

`Job for mysql.service failed because a timeout was exceeded.`

For more info see `DefaultTimeoutStartSec` in `systemd-system.conf(5)`

I suggest to remove these initial\* options to avoid further complications and
create / use another framework to initialize databases / state.
### Steps to reproduce
1. create a nix config similar to [this one](https://gist.github.com/mguentner/1a0ec2ecf251e80f5f5887e7cebf5ade#file-configuration-nix)
2. create a [sql init script / sample db](https://gist.github.com/mguentner/1a0ec2ecf251e80f5f5887e7cebf5ade#file-long_init_db-sql) that takes more than 90 seconds or
   whatever value `DefaultTimeoutStartSec` is set to.
3. delete `/var/mysql` to make sure the init scripts are executed
4. execute nixos-rebuild switch
5. wait 90 seconds
6. -> timeout, `mysql.service` is marked as failed
## Technical details
- System: NixOS: 16.09pre79453.32b7b00 (Flounder)
- Nix version: nix-env (Nix) 1.11.2
- Nixpkgs version: 16.09pre79453.32b7b00

---
GitHub: https://github.com/NixOS/nixpkgs/issues/14730
