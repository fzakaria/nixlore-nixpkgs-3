From: "ThomasMader" <ThomasMader@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Multiple lib output directories for llvm package
Date: Thu, 28 Dec 2017 09:58:44 +0000
Message-ID: <33127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33127
X-GitHub-Login: ThomasMader
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When packaging ldc I had the problem that it was not building on NixOS because of a missing file in llvm. I found a workaround to make it build but the main problem still exists.
ldc needs 'lib/cmake/llvm/LLVMConfig.cmake' and searches it via llvm-config --libdirs but this returns the path to the output path lib of llvm and the file really is in the lib directory of the normal output path of llvm.
I guess that the problem is only reproducible if enableSharedLibraries is true because only then the lib output is created for llvm as it seems.

See also http://forum.dlang.org/post/zwdoxghatwpzepbfzpsb@forum.dlang.org and following comments.

cc @Ericson2314 @LnL7 @vcunat

---
GitHub: https://github.com/NixOS/nixpkgs/issues/33127
