From: "spwhitt" <spwhitt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] gtk3: fix Darwin build
Date: Tue, 31 Mar 2015 20:48:54 +0000
Message-ID: <7112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7112
X-GitHub-Login: spwhitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Update:** this works now, no longer WIP

This is a work in progress effort to fix the gtk3 build on Darwin.
I'm currently encountering the following build error:

```
Undefined symbols for architecture x86_64:
  "_libintl_bind_textdomain_codeset", referenced from:
      _main in updateiconcache.o
  "_libintl_bindtextdomain", referenced from:
      _main in updateiconcache.o
  "_libintl_gettext", referenced from:
      _main in updateiconcache.o
  "_libintl_setlocale", referenced from:
      _main in updateiconcache.o
ld: symbol(s) not found for architecture x86_64
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/7112
base-commit: 53f1d8147db9af0aaac12deff28544f61dc05c64
