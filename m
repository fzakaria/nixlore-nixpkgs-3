From: "k0ral" <k0ral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webkitgtk_2_6: new version 2.6.1
Date: Wed, 15 Oct 2014 09:45:43 +0000
Message-ID: <4511.c59181703@nixpkgs.nixlore.dev>
In-Reply-To: <4511@nixpkgs.nixlore.dev>
References: <4511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4511#issuecomment-59181703
X-GitHub-Login: k0ral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regarding `harfbuzz-icu`, we have the following situation (where "->" stands for "depends on"):
- `webkitgtk` -> `harfbuzz` with ICU support
- `webkitgtk` -> `gtk` -> `harfbuzz` without ICU support

When building `webkitgtk`, I noticed `harfbuzz` was built twice, and both versions (with and without ICU) were added to the environment paths for cmake, which looks fine to me.
However, for some reason, cmake didn't  see the ICU-enabled version, and I had a compilation error (`hb-icu.h` header not found).

Looking at your nix expression, I guess you had the same issue and fixed it through `finding-harfbuzz-icu.patch`.
My solution was to enforce a single common dependency on `harfbuzz-icu` for both `webkitgtk` and `gtk`, but I realize it's not clean as it creates a distinct `gtk` in the store, built with `harfbuzz-icu`, only to accomodate `webkitgtk`.

Bottomline: you can ignore my sloppy attempt to fix `webkitgtk`'s build with `harfbuzz-icu` :)
