From: "bbenoist" <bbenoist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: VirtualBox Extension Pack do not use requireFile (to prevent PUEL violations) anymore
Date: Mon, 24 Jun 2013 11:08:53 +0000
Message-ID: <672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/672
X-GitHub-Login: bbenoist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I cannot run any of my virtual machines under the virtualbox version 4.2.14 updated yesterday by the commit https://github.com/NixOS/nixpkgs/commit/6c86398ff3f56794b0ef08f7613cabe8ef5652fb. This occurs even after discarding eventual savestates. 

Error message:

```
Failed to open a session for the virtual machine myvm.
Failed to load VMMR0.r0 (VERR_SYMBOL_NOT_FOUND).
```

Details:

```
Result Code: NS_ERROR_FAILURE (0x80004005)
Component: Console
Interface: IConsole {db7ab4ca-2a3f-4183-9243-c1208da92392}
```

Everything is working fine if I revert this commit and switch back to the version 4.2.12.

Did you someone ever had such an issue after upgrading virtualbox ?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/672
