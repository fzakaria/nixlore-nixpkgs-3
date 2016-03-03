From: "Baughn" <Baughn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: (ZSH?) JAVA_HOME isn't set correctly when installed to the system profile
Date: Thu, 03 Mar 2016 17:58:21 +0000
Message-ID: <13653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13653
X-GitHub-Login: Baughn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Basic info

To make sure that we are on the same page:
- Kernel: Linux madoka.brage.info 4.4.2 #1-NixOS SMP Wed Feb 17 20:31:25 UTC 2016 x86_64 GNU/Linux
- System: 16.03pre77568.40c586b (Emu)
- Nix version: nix-env (Nix) 1.11.2
- Nixpkgs version: "16.03pre77568.40c586b"
## Describe your issue here

environment.systemPackages includes openjdk. However, the JAVA_HOME environment variable is not set. While this isn't a problem for scripts run through nix-shell -i bash, it breaks scripts that aren't. Possibly part of the reason for this is my use of ZSH as a default shell.
### Expected result

JAVA_HOME should be set.
### Actual result

It is not set.
### Steps to reproduce

echo $JAVA_HOME.

Notice that it isn't set.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/13653
