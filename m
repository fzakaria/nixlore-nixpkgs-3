From: "paul-e-cooley" <paul-e-cooley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Official AWS 15.09 AMIs need to be updated with user-data fix
Date: Wed, 02 Mar 2016 21:54:08 +0000
Message-ID: <13628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13628
X-GitHub-Login: paul-e-cooley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Basic info

To make sure that we are on the same page:
- Kernel: N/A
- System: (NixOS: `15.09`, AMI: ami-8fea91ea [nixos-15.09.git.87b377dM-x86_64-hvm-ebs])
- Nix version: N/A
- Nixpkgs version: N/A
## Describe your issue here

Need to upgrade the stock AWS EC2 AMI's for 15.09x with the fix to use "user-data" as described here: https://github.com/NixOS/nixpkgs/pull/7370
### Expected result

System configures itself using the user-data information and correctly rebuilds nix-os
### Actual result

user-data is ignored.
### Steps to reproduce

Launch instance.
Add template to user-data (as discussed in https://github.com/NixOS/nixpkgs/pull/7370)
Log into instance and verify user-data settings have been ignored.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/13628
