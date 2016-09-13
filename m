From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] sudo: Allow root to use sudo to switch groups
Date: Tue, 13 Sep 2016 13:19:06 +0000
Message-ID: <18560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18560
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

The comment says that `# "root" is allowed to do anything.`.

Well if root is really allowed to do anything, then it should be allowed to switch between groups when using `sudo -g`.

Currently this is what happens:

```
> sudo -i
> sudo -g wheel id
Sorry, user root is not allowed to execute '/run/current-system/sw/bin/id' as root:wheel on matrix-central.
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/18560
base-commit: 49ba0b7896a4e8f70c2c8e9571c814e5dd1d3931
