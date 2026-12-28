From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/7]_cc-wrapper:_use_64=E2=80=90bit_file_and_time_ty?= =?utf-8?q?pes_on_32=E2=80=90bit_platforms?=
Date: Mon, 28 Dec 2026 11:54:26 +0000
Message-ID: <578642.c8149372328@nixpkgs.nixlore.dev>
In-Reply-To: <578642@nixpkgs.nixlore.dev>
References: <578642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578642#issuecomment-8149372328
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228115426.7lpLqcLh0VbrazFli1INgIrhpKYOu5FDHhMMSgcLThk@z>

(non-blocking) This will break `fex` [(full log)](https://gist.github.com/dramforever/43a856b4c6936382686f32a6ce2700e8).

```
ld.lld: error: version script assignment of 'LINUX_2.6' to symbol 'time' failed: symbol not defined
ld.lld: error: version script assignment of 'LINUX_2.6' to symbol 'gettimeofday' failed: symbol not defined
ld.lld: error: version script assignment of 'LINUX_2.6' to symbol 'clock_gettime' failed: symbol not defined
ld.lld: error: version script assignment of 'LINUX_2.6' to symbol 'clock_getres' failed: symbol not defined
clang++: error: linker command failed with exit code 1 (use -v to see invocation)
```

Presumably it wants the time32 functions. ~~Currently testing [with patch](https://gist.github.com/dramforever/43a856b4c6936382686f32a6ce2700e8#file-t64-diff) but will take a while for me to get to.~~ (**Update**: It works. see https://github.com/FEX-Emu/FEX/pull/6270)

**Update again**: Upstream seems happy about the (simplified) patch, so this will probably just go in. This is practically speaking non-blocking for time64 on i?86.
