From: "andrewrk" <andrewrk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: llvm package has broken symbolic link libLLVM.so
Date: Fri, 25 Nov 2016 23:55:54 +0000
Message-ID: <20723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20723
X-GitHub-Login: andrewrk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After updating to 17.03.git.a24728f (Gorilla):

```
andy@xps ~/d/zig> file /nix/store/p4l83x4zijag969n8phhvl7zj8qhn1yp-llvm-3.9.0/lib/libLLVM.so
/nix/store/p4l83x4zijag969n8phhvl7zj8qhn1yp-llvm-3.9.0/lib/libLLVM.so: broken symbolic link to libLLVM-3.9.so
```

This breaks the build for projects looking for libLLVM.so.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/20723
