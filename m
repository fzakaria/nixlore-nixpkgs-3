From: "woffs" <woffs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/zfs: requestEncryptionCredentials only handles rootPool
Date: Mon, 11 Jun 2018 13:05:46 +0000
Message-ID: <41838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41838
X-GitHub-Login: woffs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to

https://github.com/NixOS/nixpkgs/blob/338b407b27df2be760690c52fc0f13de0312504d/nixos/modules/tasks/filesystems/zfs.nix#L336-L352

requestEncryptionCredentials does trigger "zfs load-key -a" only in case of a root pool. Other data pools are not unlocked.

This is in contrast to the option description which says "Request encryption keys or passwords for _all_ encrypted datasets on import.".

It should handle data pools too, probably not in _initrd_, but in _createImportService_?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/41838
