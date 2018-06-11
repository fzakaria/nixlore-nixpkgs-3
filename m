From: "shmish111" <shmish111@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NixOS AMI executes user data on restart
Date: Mon, 11 Jun 2018 09:18:02 +0000
Message-ID: <41826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41826
X-GitHub-Login: shmish111
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

USER_DATA is executed on restart of an EC2 instance, this is contrary to AWS documentation and general practice. It caused me some big problems as I assumed this wouldn't happen.

### Steps to reproduce

1. Start and EC2 instance with some configuration.nix user data
2. `nixos-rebuild` the machine with some different configuration
3. restart the machine

#### Expected outcome

User data is not executed and machine state remains as it was before reboot

#### Actual outcome

Machine configuration is rolled back to the user data version

## Technical details

Please see "View and Update the Instance User Data" in https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/user-data.html

---
GitHub: https://github.com/NixOS/nixpkgs/issues/41826
