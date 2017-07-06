From: "0xABAB" <0xABAB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Manual doesn't specify that one needs to run certain commands in a login shell
Date: Thu, 06 Jul 2017 13:01:55 +0000
Message-ID: <27172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27172
X-GitHub-Login: 0xABAB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
https://nixos.org/nixos/manual/#ch-installation states

> When you first install NixOS, you’re automatically subscribed to the NixOS channel that corresponds to your installation source. For instance, if you installed from a 17.03 ISO, you will be subscribed to the nixos-17.03 channel. To see which NixOS channel you’re subscribed to, run the following as root:
>
> nix-channel --list | grep nixos

The statement as written is not precise enough. In fact, merely running as root is not the only requirement. One also needs to do this via a login shell. 

So, if one is logged in as user `alice`, then runs `su` to become root and finally one runs nix-channel --list, the output is empty. If however, one runs `su -` to start a login shell, the system works as documented. In short, please specify the execution environment better in the documentation.

## Technical details

* System: NixOS 17.03.git.81fceb2 (Gorilla)
* Nixpkgs version:  "17.03.1458.057f89b934"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/27172
