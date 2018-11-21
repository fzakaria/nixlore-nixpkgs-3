From: "cyounkins" <cyounkins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ecryptfs: mount: No such file or directory
Date: Wed, 21 Nov 2018 15:40:56 +0000
Message-ID: <27574.c440710489@nixpkgs.nixlore.dev>
In-Reply-To: <27574@nixpkgs.nixlore.dev>
References: <27574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27574#issuecomment-440710489
X-GitHub-Login: cyounkins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As of 18.09, I was able to use `$ nix-build -K -E 'let pkgs = import <nixpkgs> {}; in with import <nixpkgs/nixos> { configuration = { services.mingetty.autologinUser = "root"; virtualisation.graphics = false; security.pam.enableEcryptfs = true; boot.kernelModules = [ "ecryptfs" ]; }; }; vm' && ./result/bin/run-nixos-vm`, then
```
<<< Welcome to NixOS 18.09.1228.a4c4cbb613c (x86_64) - ttyS0 >>>

Run `nixos-help` for the NixOS manual.

nixos login: root (automatic login)

ln: failed to create symbolic link '/root/.nix-profile': File exists

[root@nixos:~]# useradd alice
[root@nixos:~]# mkdir /home/alice
[root@nixos:~]# chown alice:users /home/alice
[root@nixos:~]# passwd alice
New password:
Retype new password:
passwd: password updated successfully

[root@nixos:~]# ecryptfs-migrate-home -u alice
INFO:  Checking disk space, this may take a few moments.  Please be patient.
INFO:  Checking for open files in /home/alice
Enter your login passphrase [alice]:

************************************************************************
YOU SHOULD RECORD YOUR MOUNT PASSPHRASE AND STORE IT IN A SAFE LOCATION.
  ecryptfs-unwrap-passphrase ~/.ecryptfs/wrapped-passphrase
THIS WILL BE REQUIRED IF YOU NEED TO RECOVER YOUR DATA AT A LATER TIME.
************************************************************************


Done configuring.

chown: cannot access '/dev/shm/.ecryptfs-alice': No such file or directory
INFO:  Encrypted home has been set up, encrypting files now...this may take a while.
sending incremental file list
./
Could not unlink the key(s) from your keying. Please use `keyctl unlink` if you wish to remove the key(s). Proceedi.

========================================================================
Some Important Notes!

 1. The file encryption appears to have completed successfully, however,
    alice MUST LOGIN IMMEDIATELY, _BEFORE_THE_NEXT_REBOOT_,
    TO COMPLETE THE MIGRATION!!!

 2. If alice can log in and read and write their files, then the migration is complete,
    and you should remove /home/alice.8BmlYgj5.
    Otherwise, restore /home/alice.8BmlYgj5 back to /home/alice.

 3. alice should also run 'ecryptfs-unwrap-passphrase' and record
    their randomly generated mount passphrase as soon as possible.

 4. To ensure the integrity of all encrypted data on this system, you
    should also encrypt swap space with 'ecryptfs-setup-swap'.
========================================================================

[root@nixos:~]# su - alice
Signature not found in user keyring
Perhaps try the interactive 'ecryptfs-mount-private'

[alice@nixos:~]$ ecryptfs-mount-private
Enter your login passphrase:
Inserted auth tok with sig [a5f6985407b1adcf] into the user session keyring

INFO: Your private directory has been mounted.
INFO: To see this change in your current shell:
  cd /home/alice

[alice@nixos:~]$
```
There is `chown: cannot access '/dev/shm/.ecryptfs-alice': No such file or directory` in there but I everything seems to be OK. Can we close this issue?
