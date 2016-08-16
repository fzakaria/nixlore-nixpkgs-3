From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Handle -nostdinc++ properly in cc-wrapper.sh
Date: Tue, 16 Aug 2016 03:48:33 +0000
Message-ID: <17769.c239994191@nixpkgs.nixlore.dev>
In-Reply-To: <17769@nixpkgs.nixlore.dev>
References: <17769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17769#issuecomment-239994191
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So to make this a little more concrete, the `libc++abi` build invokes:
```
clang++
    -I/path/to/libcxxabi-3.8.0.src/include
    -I/path/to/bundled/libcxx-3.8.0.src/include
    -nostdinc++
    -c /path/to/source.cpp
```
and gets this search path:
```
#include <...> search starts here:
 /path/to/libcxxabi-3.8.0.src/include
 /path/to/bundled/libcxx-3.8.0.src/include
 ...
 /path/to/system/libcxx/include
 /path/to/system/libcxx/include/c++/v1
 ...
```
Which then breaks it because `libc++` now doesn't like appearing twice in the search path due to some unfortunate `#include_next` behavior. I think that's why we could get away with this before and can't now.
