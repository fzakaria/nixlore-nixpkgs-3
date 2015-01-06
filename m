From: "jwiegley" <jwiegley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libarchive fails to configure on Mavericks
Date: Tue, 06 Jan 2015 16:31:18 +0000
Message-ID: <5608.c68889509@nixpkgs.nixlore.dev>
In-Reply-To: <5608@nixpkgs.nixlore.dev>
References: <5608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5608#issuecomment-68889509
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is actually the exact same `zlib` failure as before, so I think the RNAME needs to be correctly set in the library, rather than wrapping as I did for `curl`:

```
configure:15752: checking size of wchar_t
configure:15757: cc -o conftest -g -O2  -I/nix/store/75k2c0qdnsnwbs59mksb1riwk22zwqav-libxml2-2.9.2/
include/libxml2  conftest.c -llzma -lcharset -lbz2 -lz  -L/nix/store/75k2c0qdnsnwbs59mksb1riwk22zwqa
v-libxml2-2.9.2/lib -lxml2 -lz -lpthread -liconv -lm >&5
configure:15757: $? = 0
configure:15757: ./conftest
dyld: Library not loaded: libz.so.1.2.8
  Referenced from: /private/var/folders/sq/906k53jd3w7cd5rf9fpc0g_00000gn/T/nix-build-libarchive-3.1
.2.drv-0/libarchive-3.1.2/./conftest
  Reason: image not found
./configure: line 1767: 73094 Trace/BPT trap: 5       ./conftest$ac_exeext
configure:15757: $? = 133
configure: program exited with status 133
```
