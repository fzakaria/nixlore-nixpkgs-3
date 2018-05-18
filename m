From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cross-compiling Clang fails because clang-tblgen must be run.
Date: Fri, 18 May 2018 01:06:00 +0000
Message-ID: <40602.c390062337@nixpkgs.nixlore.dev>
In-Reply-To: <40602@nixpkgs.nixlore.dev>
References: <40602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40602#issuecomment-390062337
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Based on https://github.com/llvm-mirror/llvm/blob/5d61ed94175695af323eff94ca92de6944bc94a0/cmake/modules/TableGen.cmake, you probably need to define `LLVM_USE_HOST_TOOLS`. Which sounds like it should be automatically enabled when cross compiling: https://github.com/alisw/clang/blob/master/CMakeLists.txt#L434
