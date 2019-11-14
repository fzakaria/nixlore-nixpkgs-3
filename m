From: "alciono" <alciono@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: programs.bash.loginShellInit produces 3 simultaneous instances of a bash script after booting
Date: Thu, 14 Nov 2019 01:29:34 +0000
Message-ID: <73374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73374
X-GitHub-Login: alciono
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Steps & behaviour**
1.  After an lsyncd implementation in a bash script like: "sudo -u k       lsyncd -rsync /home/k/  /mnt/hdd2on26/kOnBX26/k/ " 
2. nixos-rebuild switch
3. reboot
4. httop is showing 3 simultaneous sessions of lsyncd opposed to one as expected.


**Expected behavior** 
Expecting one single occurrence of a bash shell script only to occur.


**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.81, NixOS, 20.03pre200231.7827d3f4497 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.1`
 - channels(root): `"nixos-20.03pre200231.7827d3f4497"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/73374
