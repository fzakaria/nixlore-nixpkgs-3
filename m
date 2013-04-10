From: "comonoid" <comonoid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fusermount dependence (setuid?) for sshfs-fuse
Date: Wed, 10 Apr 2013 17:29:58 +0000
Message-ID: <458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/458
X-GitHub-Login: comonoid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If i install a "sshfs-fuse" package without explicitly installing "fuse", i will get
fusermount: cannot run `/nix/var/nix/profiles/default/bin/fusermount': No such file or directory
when i try to use it.
When i install "fuse" by hands — it can run fusermount and all works fine as it should.

jack_c says: Well, the problem is that fusermount _needs_ to be setuid.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/458
