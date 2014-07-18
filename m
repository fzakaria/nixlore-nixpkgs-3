From: "jwiegley" <jwiegley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nix-1.8pre3679_f609eec does not build on darwin
Date: Fri, 18 Jul 2014 09:55:44 +0000
Message-ID: <3313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3313
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
  CXX    src/libutil/affinity.o
building src/libutil/hash.o
  CXX    src/libutil/archive.o
building src/libutil/serialise.o
  CXX    src/libutil/hash.o
building src/libutil/util.o
  CXX    src/libutil/serialise.o
building src/libutil/xml-writer.o
  CXX    src/libutil/util.o
src/libutil/archive.cc: In member function 'bool nix::CaseInsensitiveCompare::operator()(const string&, const string&) const':
src/libutil/archive.cc:180:47: error: 'strcasecmp' was not declared in this scope
         return strcasecmp(a.c_str(), b.c_str()) < 0;
                                               ^
make: *** [src/libutil/archive.o] Error 1
make: *** Waiting for unfinished jobs....
builder for `/nix/store/b41nh9qcysf5vn11kv23y145wp3c7xdc-nix-1.8pre3679_f609eec.drv' failed with exit code 2
error: build of `/nix/store/b41nh9qcysf5vn11kv23y145wp3c7xdc-nix-1.8pre3679_f609eec.drv' failed
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/3313
