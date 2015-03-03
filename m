From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: llvmPackages.lldb is broken in master
Date: Tue, 03 Mar 2015 01:08:44 +0000
Message-ID: <6636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6636
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like the hash for 3.5 is just a copy of the the hash for 3.4, which means it's a mismatch. Fixing that leads to a big string of variations on

```
CMake Error at /nix/store/0w3jjmx6zll8kx1fmvwryz2iib9xp0h0-llvm-3.5.0/share/llvm/cmake/AddLLVM.cmake:282 (set_output_directory):
  set_output_directory Function invoked with incorrect arguments for function
  named: set_output_directory
Call Stack (most recent call first):
  CMakeLists.txt:230 (llvm_add_library)
  source/Plugins/Instruction/ARM64/CMakeLists.txt:3 (add_lldb_library)
```

which I'm not sure how to fix, so I'm leaving this here. 

Calling @shlevy :smile:

---
GitHub: https://github.com/NixOS/nixpkgs/issues/6636
