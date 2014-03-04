From: "rickynils" <rickynils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos: Confusion around the "su" command
Date: Tue, 04 Mar 2014 13:00:14 +0000
Message-ID: <1877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1877
X-GitHub-Login: rickynils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's a `su` command both in the `shadow` package and in `util-linux`, and they don't behave in exactly the same way. This means that if you don't have the `shadow` package installed (which is the case if `users.mutableUsers = false`), then `su` from `util-linux` is used. When you do `su - user`, it looks for `/etc/pam.d/su-l`, which is not setup on NixOS. Therefore, authentication fails. However, if you have `shadow` in `systemPackages`, `su -` works because it is not looking for `/etc/pam.d/su-l`.

I think NixOS should settle for one package and remove `su` from the others. I have no opinion on which package to settle on, though. There might also be other collisions for related binaries.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/1877
