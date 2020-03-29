From: "junjihashimoto" <junjihashimoto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] Ignore error of symlink
Date: Sun, 29 Mar 2020 15:27:52 +0000
Message-ID: <83605.c605654148@nixpkgs.nixlore.dev>
In-Reply-To: <83605@nixpkgs.nixlore.dev>
References: <83605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83605#issuecomment-605654148
X-GitHub-Login: junjihashimoto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nh2 
there are conf-files for each library(haskell's package) in $packageConfDir.
And dynamic-library-dirs is path of shared libraries the library uses.

For example, 
Assuming we have three libraries (A, B, C),
we will have A.conf, B.conf and C.conf in $packageConfDir.
When A depends on B, and B depends on C, and C has libC.so,
we will  take duplicate paths of libC.so.
But the duplicated paths are all the same, so I think we can ignore this error.

```
    for d in $(grep '^dynamic-library-dirs:' "$packageConfDir"/* | cut -d' ' -f2- | tr ' ' '\n' | sort -u); do
      for lib in "$d/"*.{dylib,so}; do
        ln -s "$lib" "$dynamicLinksDir"
        ln -sf "$lib" "$dynamicLinksDir"
      done
    done
```
