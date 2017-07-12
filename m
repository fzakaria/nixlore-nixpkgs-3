From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: macOS Sierra and Haskell "malformed mach-o: load commands size"
Date: Wed, 12 Jul 2017 16:49:50 +0000
Message-ID: <22810.c314829372@nixpkgs.nixlore.dev>
In-Reply-To: <22810@nixpkgs.nixlore.dev>
References: <22810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22810#issuecomment-314829372
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, so the other option is I think similar to @dajmaki's proposal (as I understand it) but we let `ld` link the too-long output normally. We then use `install_name_tool` to rewrite all those library references to `@loader_path/links/libname.dylib` rather than the full path, using the folder of symlinks @dajmaki puts into `lib`. If the links are somewhere else, we can also just rewrite to `@rpath/links/libname.dylib` and add an rpath load command pointing to wherever the links are.

Edit: the more robust version of this is to ensure that all Haskell-generated libraries use @rpath-relative install names so we don't have to rewrite the binaries, and then make sure that all haskell output gets the rpath injected into it at link time.
