From: "khoi-nguyen" <khoi-nguyen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Systemd v230 kills user processes
Date: Tue, 21 Jun 2016 12:25:03 +0000
Message-ID: <16395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16395
X-GitHub-Login: khoi-nguyen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The new systemd sets `KillUserProcesses` to `yes` by default, breaking applications like tmux and screen. It also breaks mosh.

I can open a pull request if you want.
### Steps to reproduce
- Ssh into a NixOS machine with systemd v230;
- Open a screen/tmux session;
- Detach from the session and disconnect from ssh;
- Reconnect to the machine via SSH;

The tmux session should be gone.
## Technical details
- System: 16.09pre85572.20a8349 (Flounder)
- Nix version: nix-env (Nix) 1.11.2
- Nixpkgs version: "16.09pre85572.20a8349"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/16395
