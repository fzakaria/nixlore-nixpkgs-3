From: "nioncode" <nioncode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [wip] p4v: 2017.3.1601999 -> 2020.1.1946989
Date: Mon, 27 Apr 2020 10:19:51 +0000
Message-ID: <86078.c619884236@nixpkgs.nixlore.dev>
In-Reply-To: <86078@nixpkgs.nixlore.dev>
References: <86078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86078#issuecomment-619884236
X-GitHub-Login: nioncode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like it is properly exported:
```
$ nm -D /nix/store/n587ax9k9rc5cxm66aiibsss60pqk6b4-gcc-9.3.0-lib/lib/libstdc++.so.6 | grep _ZNSt20bad_array_new_lengthD1Ev
00000000000ac730 T _ZNSt20bad_array_new_lengthD1Ev
```

The store path is what is written in the `p4merge.bin` wrapper as `LD_LIBRARY_PATH`, so this should be the correct library.

But it looks like the Qt libraries are expecting something with `version Qt_5` in the symbol and I don't know what this means or how to change the Qt libraries to not require this.
