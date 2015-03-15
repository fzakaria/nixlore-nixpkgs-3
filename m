From: "giogadi" <giogadi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cmake does not build libraries with fully-specified install name (Darwin)
Date: Sun, 15 Mar 2015 21:01:08 +0000
Message-ID: <6821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6821
X-GitHub-Login: giogadi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This issue only affects Darwin.

Currently, nix's cmake derivation builds libraries without a fully specified install name. This makes it difficult to link to these libraries and can cause problems, such as issue #2800. This particular issue was fixed by patching the library's CMakeLists.txt file to fully specify the library's install name.

This will continue to be an issue for any nix package built with cmake on Darwin. How should this be addressed? One potential solution would be to generalize the solution to #2800 to all cmake derivations by adding this line to cmake/setup_hook.sh:

```
cmakeFlags="-DCMAKE_INSTALL_NAME_DIR=$prefix/lib $cmakeFlags"
```

This might work just fine, but could cause issues if library authors instead install the library to lib64 or some other non-standard directory.

Does anyone have any ideas? Pinging @jwiegley since he has dealt with this issue before.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/6821
