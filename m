From: "purefn" <purefn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: VBoxManage should be suid when hardening is enabled
Date: Mon, 28 Dec 2015 21:09:27 +0000
Message-ID: <12005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12005
X-GitHub-Login: purefn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was trying to use vagrant with VirtualBox and was receiving errors indicating that the virtual machine couldn't be started, with an error saying, "Kernel driver not accessible". When trying to start the virtual machine with `VBoxManage startvm` the same problem occurred, even though my user is in the `vboxusers` group.

After disabling hardening, I was able to successfully use vagrant to with VirtualBox. I noticed that `VBoxManage` is not being [suid](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/virtualisation/virtualbox-host.nix#L66). I think that would solve this problem.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/12005
