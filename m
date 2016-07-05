From: "surr" <surr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unable to set locale for ssh session
Date: Tue, 05 Jul 2016 09:51:25 +0000
Message-ID: <16721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16721
X-GitHub-Login: surr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Default value for LANG cannot be overriden by ssh session.
I have added "AcceptEnv LANG LANGUAGE LC_*" to sshd configuration (via services.openssh.extraConfig) but LANG is still set to nixos default value. 

Probably, the values of locale-related environment variables should be set only when not defined.
## Technical details

NixOS: 16.09pre85931.125ffff

---
GitHub: https://github.com/NixOS/nixpkgs/issues/16721
