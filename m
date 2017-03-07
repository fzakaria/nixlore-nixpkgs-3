From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: createHome does not set permissions
Date: Tue, 07 Mar 2017 21:42:35 +0000
Message-ID: <23619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23619
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
The documentation of `users.users.<user>.createHome` states that if the directory already exists the permissions will be modified to match the user however this does not seem to work

### Steps to reproduce
```
# mkdir /home/arian
```
Now make a user arian:
```nix
users.users.arian = {
  isNormalUser = true;
  createHome = true;
};
```
Now `ls -al /home/arian`. Owner is root instead of Arian.

## Technical details
 Clean Nixos 16.09 install
* System: 16.09.1021.0cb2838

---
GitHub: https://github.com/NixOS/nixpkgs/issues/23619
