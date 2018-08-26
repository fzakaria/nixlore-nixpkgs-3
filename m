From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sc-controller: 0.4.3 -> 0.4.4
Date: Sun, 26 Aug 2018 22:56:58 +0000
Message-ID: <45144.c416079069@nixpkgs.nixlore.dev>
In-Reply-To: <45144@nixpkgs.nixlore.dev>
References: <45144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45144#issuecomment-416079069
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Found another issue: the program also needs libbluetooth.so but adding bluez to the library path doesn't work for some reason. Interestingly it works for python3 but not python2:
```
$ set -x LD_LIBRARY_PATH="/nix/store/fp5gdlhl7zv0qb3n1d54dyq1mpkj9ssx-bluez-5.50/lib"
$ nix run nixpkgs.python3 -c python3 -c "from ctypes.util import find_library; print(find_library('bluetooth'))"
libbluetooth.so.3
$ nix run nixpkgs.python2 -c python2 -c "from ctypes.util import find_library; print(find_library('bluetooth'))"
None
```
