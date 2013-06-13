From: "lovek323" <lovek323@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] Get vim_configurable compiling on darwin
Date: Thu, 13 Jun 2013 12:23:26 +0000
Message-ID: <617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/617
X-GitHub-Login: lovek323
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had to do several things to get this working:
- add `libintlOrEmpty` to `buildInputs` for `atk`, `gdk-pixbuf` and `gtk2`
- fix include path for `pixman` in `cairo`
- fix include path for `cairo` in `pango`
- allow cups to be disabled in `gtk2` by setting a flag in `config`
- use `gccApple` to build `vim` (the configure script incorrectly determined the architecture on which it was building and defined some X11 function incorrectly)
- enabled `darwinSupport` when building on darwin
- disabled `patchelf` when building on darwin

As usual, I have tested this on my own OS X box and a CentOS box sitting on EC2.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/617
base-commit: e5c7533b6c9278e35a4f2beb2716476ee55ad181
