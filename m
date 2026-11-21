From: "davidkern" <davidkern@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] tracy: 0.13.1 -> {0.14.1, 0.15.1}
Date: Sat, 21 Nov 2026 20:09:41 +0000
Message-ID: <590887.c7068548906@nixpkgs.nixlore.dev>
In-Reply-To: <590887@nixpkgs.nixlore.dev>
References: <590887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590887#issuecomment-7068548906
X-GitHub-Login: davidkern
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261121200941.IhbO40qfgfyV9s6BqkWKHZ7is1-Yr3kfbP-L_sQ3JFk@z>

Few things, none required, but suggested:

---
I'd suggest patching out `include(${CMAKE_CURRENT_LIST_DIR}/../cmake/manual.cmake)` from CMakeLists.txt entirely and just replace it with:
```
find_package(Python3 COMPONENTS Interpreter REQUIRED)
find_program(TRACY_PANDOC pandoc)
```

Hopefully being more targeted will keep it applying in future versions?

---

Originally we were going to keep three major releases around and have that documented in the README. I think we could drop 0.11 now? Though dropping 0.12 kind of feels too recent? Or maybe it should go too? Regardless, whatever gets dropped the README should get updated to whatever the rule actually is. I didn't expect there to be this many versions so soon!

---

There is a whole table in the README that describes what version deps each tracy version gets and how we get them. That's now drifting so I think we should remove it from the README and if there is anything really important to know in those tables, just put them in comments in the version-specific definitions.

---

And lastly - somehow I managed to add myself to the maintainers-list, but then I entirely missed putting myself in as a maintainer on this package. Could you add me to the package definition please?
