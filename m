From: "nyarla" <nyarla@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pyopengl: `from OpenGL import GL` throws error after version bump to 3.1.4
Date: Sun, 02 Feb 2020 01:51:44 +0000
Message-ID: <76822.c581088715@nixpkgs.nixlore.dev>
In-Reply-To: <76822@nixpkgs.nixlore.dev>
References: <76822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76822#issuecomment-581088715
X-GitHub-Login: nyarla
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

I found this bug is triggered by PyOpenGL's `OpenGL/platform/ctypesloader.py` was changed.

On 3.1.0, `OpenGL/platform/ctypesloader.py` is used the filename of share library by argument `{name}` if absolute path, but on 3.1.4 is only used the `lib/{name}.so` filename. It's (maybe) changed  at this commit:

* [Try to load DLL versions 9->0 directly (including via preload) rather than introspecting ld cache](https://bazaar.launchpad.net/~mcfletch/pyopengl/trunk/revision/1011#OpenGL/platform/ctypesloader.py)

So [currently nixpkgs definition](https://github.com/NixOS/nixpkgs/blob/c5720f531bfdc408c23972a5685d5edf1a8267ea/pkgs/development/python-modules/pyopengl/default.nix) of PyOpenGL is just replaced `{name}` parameter to `/nix/store/...` path, however on 3.1.4 should patch the another way.
