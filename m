From: "wedens" <wedens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libvirt is too old for qemu in unstable
Date: Wed, 26 Feb 2020 09:19:27 +0000
Message-ID: <81102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81102
X-GitHub-Login: wedens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently, qemu version is 4.2.0 and libvirt is 5.4.0. As I've already mentioned [here](https://github.com/NixOS/nixpkgs/pull/76065#issuecomment-569632713) there are some incompatibilities between qemu >= 4.1 and libvirt < 5.6.0. In some cases it may significantly affect performace (e.g. typical windows vm with vfio).

The latest libvirt version is [6.0.0](https://libvirt.org/news.html#v6.0.0). So, I think it's time to upgrade.

Unfortunately, it seems that something has changed in libvirt build process and just changing version/hash in existing derivation is not enough.

/cc @fpletz @globin (libvirt maintainers)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/81102
