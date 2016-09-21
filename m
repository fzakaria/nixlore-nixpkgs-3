From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-install doesn't ask for root password anymore
Date: Wed, 21 Sep 2016 12:49:10 +0000
Message-ID: <18808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18808
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since a while doing a stock installation (which doesn't set `mutableUsers = false`) doesn't ask for the root password anymore.

Probably the `if [ -z "$noRootPasswd" ] && [ -x $mountPoint/var/setuid-wrappers/passwd ] && [ -t 0 ]; then` check doesn't work since the latest setuid wrapper changes, as the absolute symlink resolves incorrectly in the installing host.

```
+ ls -lah /mnt/var/setuid-wrappers
lrwxrwxrwx 1 root root 51 Sep 21 15:41 /mnt/var/setuid-wrappers -> /run/setuid-wrapper-dirs/setuid-wrappers.zHrN5I4dUK
```

cc @domenkozar

---
GitHub: https://github.com/NixOS/nixpkgs/issues/18808
