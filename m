From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] flightgear: 2017.3.1 -> 2018.2.2
Date: Tue, 28 Aug 2018 17:04:31 +0000
Message-ID: <45487.c416664536@nixpkgs.nixlore.dev>
In-Reply-To: <45487@nixpkgs.nixlore.dev>
References: <45487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45487#issuecomment-416664536
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
ObjectWrapperManager::addCompressor(): 'null' already exists.
ObjectWrapperManager::addCompressor(): 'zlib' already exists.

Program received signal SIGSEGV, Segmentation fault.
0x00007fffefb08af8 in vtable for __cxxabiv1::__si_class_type_info ()
   from /nix/store/6nqk63zypz177ng87gx6r1zl89rlxd11-gcc-7.3.0-lib/lib/libstdc++.so.6

(gdb) bt
#0  0x00007fffefb08af8 in vtable for __cxxabiv1::__si_class_type_info ()
   from /nix/store/6nqk63zypz177ng87gx6r1zl89rlxd11-gcc-7.3.0-lib/lib/libstdc++.so.6
#1  0x00007ffff4eca6f9 in osg::Drawable::setUseDisplayList(bool) ()
   from /nix/store/rng7yj6qksbxf8ii90digsdnzr1a516n-openscenegraph-3.6.2/lib/libosg.so.157
#2  0x000000000159c06c in simgear::CloudShaderGeometry::CloudShaderGeometry() ()
#3  0x00000000007e191a in _GLOBAL__sub_I_CloudShaderGeometry.cxx ()
#4  0x0000000001777c5d in __libc_csu_init ()
#5  0x00007fffeee51b1d in __libc_start_main ()
   from /nix/store/hx54ggnr64g1g0wggdfvgdm42r2bs1kv-glibc-2.27/lib/libc.so.6
#6  0x00000000007e346a in _start ()
```
