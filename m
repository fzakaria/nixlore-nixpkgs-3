From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Make efivarfs read-only by default
Date: Sat, 30 Jan 2016 15:02:23 +0000
Message-ID: <12697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12697
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have become aware of https://github.com/systemd/systemd/issues/2402. It sounds very concerning that someone can brick his motherboard simply by running `rm` as root, so I propose we add some protection against that. My idea is as follows:
- Make `efivarfs` read-only via fstab, as was proposed in the upstream issue. 
- Patch software that needs access to it to clone a new filesystem namespace and remount `efivarfs` read-write there. Namespace ensures that it will be read-write only for that process and that it will be cleant up automatically. 

So far I can think of very few software that needs such patching:
- `systemctl --firmware-setup reboot`(I have no idea what this does) 
- `efibootmgr`
- `grub-install`, but if I remember correctly it works through `efibootmgr`

The patch would consist of only three consecutive syscalls (I did things like that in our userspace FHS chroot). 

I'm willing to implement necessary changes, but I want to know if the community agrees with my concern first, as the issue is somewhat controversial. 

Note that I'm very much against discussing whether upstream did the right thing here! Please, let's not continue the flame war and instead agree on whether we want this or not.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/12697
