From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] cling: init at 0.7.0
Date: Fri, 12 Jul 2019 22:39:12 +0000
Message-ID: <64319.c511054496@nixpkgs.nixlore.dev>
In-Reply-To: <64319@nixpkgs.nixlore.dev>
References: <64319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64319#issuecomment-511054496
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @veprbl ! I can confirm Cling builds successfully with this change.

However, if you try to launch `bin/cling` you get a new error that didn't exist with the old method:
```
ERROR in cling::CIFactory::createCI():
  resource directory /nix_frozen/store/kagpsvblyy3kqgyh7v0cwsjc4q655q68-cling-unstable-2018-11-20/bin/../lib/clang/5.0.0 not found!
In file included from input_line_1:1:
In file included from /usr/include/c++/8/new:40:
In file included from /usr/include/c++/8/exception:143:
In file included from /usr/include/c++/8/bits/exception_ptr.h:38:
/usr/include/c++/8/bits/cxxabi_init_exception.h:38:10: fatal error: 'stddef.h' file not found
#include <stddef.h>
         ^~~~~~~~~~
```
It looks like Cling does indeed expect to find libs at a certain path relative to its own binary.

Not sure to what extent we can customize this. I'll take a look when I can find the time. But the wrapper idea is looking more and more attractive :)
