From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: VCV Rack build broken
Date: Tue, 15 Oct 2019 14:46:18 +0000
Message-ID: <71189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71189
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

VCV-Rack build is now broken, because the commit `d9ab59efc781c392128a449361a381fcc93cf6f3` is not available from https://github.com/AndrewBelt/glfw.git anymore. (Somebody force-pushed and made the commit orphan?)

**To Reproduce**
Steps to reproduce the behavior:
1. be on unstable or 19-09
2. nix-shell -p vcv-rack
3. observe failure

```
fatal: reference is not a tree: d9ab59efc781c392128a449361a381fcc93cf6f3
Unable to checkout d9ab59efc781c392128a449361a381fcc93cf6f3 from https://github.com/AndrewBelt/glfw.git.
builder for '/nix/store/rbx2i63cznbcncmn5871fhd7bhw1mj2p-source.drv' failed with exit code 1
cannot build derivation '/nix/store/7pzfqw3y08zi1mn3j1dcbscjdf3ms2ln-VCV-Rack-1.1.5.drv': 1 dependencies couldn't be built
error: build of '/nix/store/7pzfqw3y08zi1mn3j1dcbscjdf3ms2ln-VCV-Rack-1.1.5.drv' failed
```

**Expected behavior**

VCV Rack is installed.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/71189
