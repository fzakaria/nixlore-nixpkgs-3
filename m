From: "blueyed" <blueyed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing LibLUV dependency for most recent neovim versions
Date: Sun, 28 Jul 2019 16:01:28 +0000
Message-ID: <64400.c515774319@nixpkgs.nixlore.dev>
In-Reply-To: <64400@nixpkgs.nixlore.dev>
References: <64400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64400#issuecomment-515774319
X-GitHub-Login: blueyed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The problem is that our library is named `luv.so` instead of `libluv.so`

Why?

Neovim's CMake looks for "luv" as the library name, so this translates to "libluv.so" then.

You could use `-DLIBLUV_LIBRARY:FILEPATH=/path/to/luv.so` I guess, but I wonder why not using `libluv.so` from the beginning.
