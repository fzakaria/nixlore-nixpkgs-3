From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: macOS Sierra and Haskell "malformed mach-o: load commands size"
Date: Wed, 12 Jul 2017 16:57:40 +0000
Message-ID: <22810.c314831733@nixpkgs.nixlore.dev>
In-Reply-To: <22810@nixpkgs.nixlore.dev>
References: <22810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22810#issuecomment-314831733
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, just more breathing room (re-export would be sustainable fix). And I don't actually understand #25537. My understanding is that that wouldn't help if GHC isn't doing weird things with `ld`, because even if you create a folder full of symlinks to dylibs and tell `ld` to use those via `-L`, it'll ignore the path you provide and use the official "install name" (baked into the dylib) attached to the library.

So as an example of what I'm saying:

1. Create `/path/to/my/libdylib.dylib` (and when creating, it _must_ have an install name, probably set to `/path/to/my/libdylib.dylib`)
2. `ln -s /path/to/my/libdylib.dylib /another/path/libdylib.dylib` 
3. `ld -L /another/path -ldylib ...`
4. `otool -L` will show you that libdylib is referenced via `/path/to/my/libdylib.dylib`, not `/another/path`
