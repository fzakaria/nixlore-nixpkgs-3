From: "grp" <grp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] xcbuild: add wrapper
Date: Tue, 08 Nov 2016 00:15:06 +0000
Message-ID: <16540.c259005904@nixpkgs.nixlore.dev>
In-Reply-To: <16540@nixpkgs.nixlore.dev>
References: <16540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16540#issuecomment-259005904
X-GitHub-Login: grp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Xcode and xcbuild always use the `clang` driver to compile C++, not `clang++`, so I don't think that's the issue. (They do use `clang++` to link.)

Looking at your code, I don't see libc++ going into the toolchain? I don't know Nix; might just be missing it, but if not: clang is going to look for it in there under `/usr/include/c++/v1`: https://github.com/llvm-mirror/clang/blob/3353f9f983c8bf75af288b1ab60e0fdffb1d003a/lib/Frontend/InitHeaderSearch.cpp#L457
