From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvm: 3.8.0 -> 3.9.0
Date: Tue, 30 Aug 2016 20:27:25 +0000
Message-ID: <18007.c243569417@nixpkgs.nixlore.dev>
In-Reply-To: <18007@nixpkgs.nixlore.dev>
References: <18007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18007#issuecomment-243569417
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yep, rebasing this change onto master causes lldb to fail to build due to same string format issue:

```
[ 89%] Building CXX object source/API/CMakeFiles/liblldb.dir/__/__/scripts/LLDBWrapPython.cpp.o
/nix/tmp/nix-build-lldb-3.9.0rc3.drv-0/lldb-3.9.0rc3.src/build/scripts/LLDBWrapPython.cpp: In function 'PyObject* _wrap_SBError_SetErrorStringWithFormat__SWIG_3(PyObject*, PyObject*)':
/nix/tmp/nix-build-lldb-3.9.0rc3.drv-0/lldb-3.9.0rc3.src/build/scripts/LLDBWrapPython.cpp:21430:70: error: format not a string literal and no format arguments [-Werror=format-security]
     result = (int)(arg1)->SetErrorStringWithFormat((char const *)arg2);
                                                                      ^
```
