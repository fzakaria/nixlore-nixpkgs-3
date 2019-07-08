From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] cling: init at 0.7.0
Date: Mon, 08 Jul 2019 16:07:26 +0000
Message-ID: <64319.c509289469@nixpkgs.nixlore.dev>
In-Reply-To: <64319@nixpkgs.nixlore.dev>
References: <64319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64319#issuecomment-509289469
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Axel-Naumann Thank you for your answer. We are not planning to compile cling with potentially incompatible versions of clang or llvm, this will only confuse and inconvenience our cling users. The actual question we have is whether we could make separate builds for llvm, clang and cling. Basically, we already know that we can do
```bash
cd /src/llvm
cmake -DCMAKE_INSTALL_PATH=/foo/llvm .
make install
```
and then use this installation of llvm when building clang:
```bash
cd /src/clang
PATH=/foo/llvm/bin:$PATH cmake -DCMAKE_INSTALL_PATH=/foo/clang .
make install`
```
Now the question is: is it okay to also build cling in a separate build? I would imagine it will work something like:
```bash
cd /src/cling
PATH=/foo/llvm/bin:/foo/clang/bin:$PATH cmake -DCMAKE_INSTALL_PATH=/foo/cling .
make install
```
The problem with building cling in-tree is that it will install llvm and clang binaries/headers/libraries, which we would not want to have in the same path. We would also like to have separate builds to improve caching, e.g. we don't want to rebuild llvm on any minor change to cling.
