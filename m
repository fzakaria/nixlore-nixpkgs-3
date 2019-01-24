From: "smaret" <smaret@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gdb does not work on macOS Mojave
Date: Thu, 24 Jan 2019 09:03:25 +0000
Message-ID: <51293.c457119536@nixpkgs.nixlore.dev>
In-Reply-To: <51293@nixpkgs.nixlore.dev>
References: <51293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51293#issuecomment-457119536
X-GitHub-Login: smaret
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still not working.

I'm not sure how `gdb` uses `binutils`. The binary isn't linked against it:

```
% otool -L gdb
gdb:
	/nix/store/idgg2ss7a457f6mj5vq8pmhj31a2dmdv-readline-6.3p08/lib/libreadline.6.dylib (compatibility version 6.0.0, current version 6.3.0)
	/nix/store/14r7mlpqpmyasbfvccskzld7lzh48572-zlib-1.2.11/lib/libz.dylib (compatibility version 1.0.0, current version 1.2.11)
	/nix/store/mxw8k3jjag288cjk7qk4aycvcqsh000y-ncurses-6.1-20190112/lib/libncursesw.6.dylib (compatibility version 6.0.0, current version 6.0.0)
	/nix/store/4n305f16w7z7csw2lsflr379biid9aph-Libsystem-osx-10.11.6/lib/libSystem.B.dylib (compatibility version 1.0.0, current version 1226.10.1)
	/nix/store/x6vai6pdzmmr5mqhwbr86qz76ffxqsl4-python3-3.7.2/lib/libpython3.7m.dylib (compatibility version 3.7.0, current version 3.7.0)
	@rpath/CoreFoundation.framework/Versions/A/CoreFoundation (compatibility version 150.0.0, current version 1454.90.0)
	/nix/store/hm91n39fnhp2nn6njpnmr66b91yd1sl5-expat-2.2.6/lib/libexpat.1.dylib (compatibility version 8.0.0, current version 8.8.0)
	/nix/store/06pj3piyaxryxd6sasrdmz45m6chchvv-mpfr-4.0.1/lib/libmpfr.6.dylib (compatibility version 7.0.0, current version 7.1.0)
	/nix/store/7b8af3z6pp4v89h8b350afchsh0c534r-libc++-5.0.2/lib/libc++.1.0.dylib (compatibility version 1.0.0, current version 1.0.0)
```
