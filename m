From: "veninga" <veninga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: rxvt-unicode on kernel 5.x garbles the screen after short time working
Date: Tue, 18 Feb 2020 13:40:50 +0000
Message-ID: <80439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80439
X-GitHub-Login: veninga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After upgrading the kernel from 4 to 5 rxvt-unicode garbles the screen after short time working. Also keystrokes do not get the right response when you expect it. On linux-4 everything looks fine.

**To Reproduce**
Steps to reproduce the behavior:
1. install version linux-5.4.17 kernel
2. Reboot machine
3. Login (xmonad windows manager)
4. Use urxvt for a few seconds.
5. Updates of screen don't work the way you expect, keystrokes seems delayed until others keystrokes arive.

**Expected behavior**
Normal screen updates corresponding to the commands you run.

**Screenshots**
If applicable, add screenshots to help explain your problem.

**Additional context**
Downgrade of only the kernel gives the desired result. Other terminal programs dont have the problem, xterm, lilyterm, alacrtty, rxvt just work.

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.17, NixOS, 20.03pre212208.8130f3c1c2b (Markhor)`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.2`
 - channels(root): `"nixos-20.03pre212208.8130f3c1c2b, nixos-rel-19.09-19.09.2079.8731aaaf8b3"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/80439
