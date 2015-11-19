From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] xfsprogs: Extend patch to make xfs_mdrestore and xfs_quota work
Date: Thu, 19 Nov 2015 22:19:42 +0000
Message-ID: <11159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11159
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previously these tools were failing to start with:

```
xfs_mdrestore: error while loading shared libraries: libxfs.so.0: \
        cannot open shared object file: No such file or directory
xfs_quota: error while loading shared libraries: libxcmd.so.0: \
        cannot open shared object file: No such file or directory
```

Extend the `4.2.0-sharedlibs.patch` to make those programs work as well.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/11159
base-commit: 5823ff2a927d56d325b0bb89bb186e44c9681c54
