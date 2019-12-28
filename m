From: "hartwork" <hartwork@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Graphical installer ISO drops into emergency shell during boot
Date: Sat, 28 Dec 2019 18:04:13 +0000
Message-ID: <76619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76619
X-GitHub-Login: hartwork
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 **Describe the bug / To Reproduce**
Hi! QEMU does not provide proper networking to my VM but I was told that graphical install should boot fine without network and @arianvp asked me to open a bug...

So my case is:
- `sudo qemu-system-x86_64 -m $((4 * 1024)) -hda /dev/loop2 -cdrom ~/Desktop/nixos-graphical-19.09.1686.69ed29f5f41-x86_64-linux.iso`
- (20G space behind `/dev/loop2`)
- (No effort to provide full network connectivity to the VM from the host)
- Select first entry during boot
- Be dropped into emergency shell, see screenshot — i.e. booting stops

**Expected behavior**
I was told that the graphical installer is supposed to work without network

**Screenshots**
![Screenshot_20191228_183030](https://user-images.githubusercontent.com/1577132/71547732-21ffa980-29a4-11ea-9ae9-e8707285624d.png)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/76619
