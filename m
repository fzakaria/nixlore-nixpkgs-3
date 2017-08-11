From: "marvin2k" <marvin2k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libsigcxx: do not export "-std=c++11" via pkg-config
Date: Fri, 11 Aug 2017 12:11:04 +0000
Message-ID: <28149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28149
X-GitHub-Login: marvin2k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


The values contained in the "Cflags" variable of a `.pc` file, like `-std=c++11` as added in [this](https://github.com/NixOS/nixpkgs/blob/83f8ffb11d0a229873d6e4895865a1eed11aa1f0/pkgs/development/libraries/libsigcxx/default.nix#L15) patch, will be added to C_FLAGS by CMakes `pkg-config` module. `gcc` is happily tugging along, but `clang` will complain fatally:
```text
error: invalid argument '-std=c++11' not allowed with 'C/ObjC'
```
so maybe skip this patch? See also [gnome](https://bugzilla.gnome.org/show_bug.cgi?id=755750#c19) and [debian](https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=800399). Note: I did not buildtest anything, just debugged my problem ;-)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/28149
