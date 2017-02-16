From: "acowley" <acowley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghostscript: fix installed library name on darwin
Date: Thu, 16 Feb 2017 20:09:40 +0000
Message-ID: <22875.c280444526@nixpkgs.nixlore.dev>
In-Reply-To: <22875@nixpkgs.nixlore.dev>
References: <22875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22875#issuecomment-280444526
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It doesn't seem to:
```
$ cd $(nix-build --no-out-link '<nixpkgs>' -A ghostscript)
$ otool -L bin/gs
bin/gs:
	/nix/store/7pr4ir0cb0k5k0v1fb8lpx0zalsrcb4x-ghostscript-9.20/lib/libgs.dylib.9.20 (compatibility version 0.0.0, current version 0.0.0)
	/nix/store/6f6kw88dcq5cfl2dhzs9cyvkpp9vl2i9-Libsystem-osx-10.11.6/lib/libSystem.B.dylib (compatibility version 1.0.0, current version 1226.10.1)
```
My understanding is that the `preFixup` is making up for linking the library in the build directory, and at that point the lib doesn't have its own name fixed up.
