From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Disabling x11-ssh-askpass while still using Xserver
Date: Fri, 28 Apr 2017 15:28:40 +0000
Message-ID: <25290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25290
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It appears that the SSH program module in nix, forces the use of an askpass program if xserver is enabled.

https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/programs/ssh.nix#L220
https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/programs/ssh.nix#L231
https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/programs/ssh.nix#L37-L41

If you wanted to not use a graphical askpass program while still using xserver, what would be right solution to this? Just set `programs.ssh.askPassword` to an empty string? In such a case, the environment variable is still defined, but just set to an empty variable, some non-ssh programs may rely on this variable and behave strangely if its set to an empty string.

I got caught out on this when trying to use git push on an XMonad workspace, and I couldn't see the graphical prompt, expecting just a terminal prompt. Eventually figured out that it had something to do with askpass when I noticed that sudo git push worked and didn't hang.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/25290
