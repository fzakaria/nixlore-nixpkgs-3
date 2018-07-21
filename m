From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell: remove unused LDFLAGS in generic-builder
Date: Sat, 21 Jul 2018 11:48:17 +0000
Message-ID: <43825.c406790216@nixpkgs.nixlore.dev>
In-Reply-To: <43825@nixpkgs.nixlore.dev>
References: <43825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43825#issuecomment-406790216
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If you limit yourself to depth 1, lots of packages will break [...]

No, it won't break. If you have some package creating `$foo/lib/foo/libfoo.so`, then a linker flag `-L 
$foo/lib` cannot possibly be used to reach that `.so` file. `gcc -lfoo` won't work since that would look for `$foo/lib/libfoo.so`. And `gcc -lfoo/foo` won't work either since GCC will look for `$foo/lib/libfoo/foo.so`.

Though now I realize that while this should always work for Linux, I have no idea about other platforms.
