From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Glib-alike packages with lib/pkgname/include/pkgnameconfig.h are splitted the wrong way
Date: Wed, 13 Apr 2016 23:33:54 +0000
Message-ID: <14673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14673
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

At least `glib` has `lib/glib-2.0/include/glibconfig.h` in its `out` output. It's fine while we use `pkgconfig` but breaks CMake packages which expect it to be in `dev` output. I think it's the right place for it, after all.

I'm slowly searching for those packages and patching them one-by-one but this is a slow manual process. Maybe someone has an idea how to automate it? Also, do we want to do this at all or maybe fix it somehow else?

cc @vcunat

---
GitHub: https://github.com/NixOS/nixpkgs/issues/14673
