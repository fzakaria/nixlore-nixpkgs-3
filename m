From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python improvement: import all modules after the build is finished
Date: Wed, 27 Aug 2014 17:58:52 +0000
Message-ID: <3821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3821
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It might be a good idea to import all module once a package is built. It will detect missing dependencies and other errors at build time.

One good reason for such behaviour is that pypy cffi verifier writes some files on first import. If we don't  do this during build time, Nix throws permissions errors due to readonly store.

Sample code to get all modules for a package:

```
import pkgutil
import email

package = email
for importer, modname, ispkg in pkgutil.walk_packages(path=package.__path__,
                                                      prefix=package.__name__+'.',
                                                      onerror=lambda x: None):
    print(modname)
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/3821
