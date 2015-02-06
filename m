From: "jcbrand" <jcbrand@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cannot build mozilla: (error: 'RemoveEntry' was not declared in this scope)
Date: Fri, 06 Feb 2015 12:04:16 +0000
Message-ID: <6199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6199
X-GitHub-Login: jcbrand
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm trying to install mozilla from the nixos channel and get the following traceback:
```
nsBaseHashtable.h:146:35: note: declarations in dependent base 'nsTHashtable<nsBaseHashtableET<nsCharPtrHashKey, nsCOMPtr<nsISupports> > >' are not found by unqualified lookup
nsBaseHashtable.h:146:35: note: use 'this->PutEntry' instead
nsBaseHashtable.h: In instantiation of 'void nsBaseHashtable<KeyClass, DataType, UserDataType>::Remove(nsBaseHashtable<KeyClass, DataType, UserDataType>::KeyType) [with KeyClass = nsCharPtrHashKey; DataType = n
sCOMPtr<nsISupports>; UserDataType = nsISupports*; nsBaseHashtable<KeyClass, DataType, UserDataType>::KeyType = const char*]':
nsProperties.cpp:87:5:   required from here
nsBaseHashtable.h:160:47:  , and no declarations were found by argument-dependent lookup at the point of instantiation [-fpermissive]
   void Remove(KeyType aKey) { RemoveEntry(aKey); }
                                               ^
nsBaseHashtable.h:160:47: note: declarations in dependent base 'nsTHashtable<nsBaseHashtableET<nsCharPtrHashKey, nsCOMPtr<nsISupports> > >' are not found by unqualified lookup
nsBaseHashtable.h:160:47: note: use 'this->RemoveEntry' instead
make[4]: *** [nsProperties.o] Error 1
make[4]: Leaving directory `/tmp/nix-build-mozilla-1.7.12.drv-0/mozilla/xpcom/ds'
make[3]: *** [libs] Error 2
make[3]: Leaving directory `/tmp/nix-build-mozilla-1.7.12.drv-0/mozilla/xpcom'
make[2]: *** [tier_2] Error 2
make[2]: Leaving directory `/tmp/nix-build-mozilla-1.7.12.drv-0/mozilla'
make[1]: *** [default] Error 2
make[1]: Leaving directory `/tmp/nix-build-mozilla-1.7.12.drv-0/mozilla'
make: *** [build] Error 2
builder for ‘/nix/store/rbsz15y3lk61sb0p50hmmhhrmp8fvfgl-mozilla-1.7.12.drv’ failed with exit code 2
cannot build derivation ‘/nix/store/drckg3j3ayvkp873izm7r0jwifq6zidh-system-path.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/smcz533djp9yp6cd1b9ydwlvfsfr992p-nixos-14.12.374.61adf9e.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/smcz533djp9yp6cd1b9ydwlvfsfr992p-nixos-14.12.374.61adf9e.drv’ failed
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/6199
