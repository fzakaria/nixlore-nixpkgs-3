From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Python: hardcode abs path to library in ffi.dlopen('library') in case of CFFI module
Date: Mon, 25 Jan 2016 14:34:37 +0000
Message-ID: <12608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12608
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

More packages are starting to use cffi in ABI-mode to load libraries. Setting LD_LIBRARY_PATH helps finding the needed libraries and allows a package to be build, installed and tested. However, afterwards the package becomes unusable because the library cannot be found anymore.

So far I used sed to replace the argument to dlopen with an absolute path. Maybe we can do it a bit nicer?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/12608
