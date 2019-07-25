From: "ashkitten" <ashkitten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: linux depends on utillinux
Date: Thu, 25 Jul 2019 07:18:44 +0000
Message-ID: <65363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65363
X-GitHub-Login: ashkitten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

since commit e8fcced76e7f076340cd742c7179b5f4d32f079c, `linux` 4.15 and up depend on on `utillinux`. as far as i can tell, it does not need this dependency.

https://github.com/NixOS/nixpkgs/pull/32137#discussion_r153458192 suggests that it was initially included for the `eject` binary, but i am not aware of that being a requirement and @ElvishJerricco reports that the kernel builds fine without the `utillinux` dependency. 

furthermore, `utillinux` pulls in other unnecessary dependencies like `systemd`. if we truly need binaries which it provides, we should consider `busybox` as an alternative.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/65363
