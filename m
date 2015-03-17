From: "giogadi" <giogadi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cmake does not build libraries with fully-specified install name (Darwin)
Date: Tue, 17 Mar 2015 21:34:30 +0000
Message-ID: <6821.c82608828@nixpkgs.nixlore.dev>
In-Reply-To: <6821@nixpkgs.nixlore.dev>
References: <6821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6821#issuecomment-82608828
X-GitHub-Login: giogadi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In case it helps, I'll try to clarify the problem:

When Darwin builds a shared library `foo.dylib`, it also embeds a path called an "install name". Let's say you linked an executable `my_app` to this library `foo.dylib`. When you run `my_app`, Darwin uses `foo.dylib`'s install name to find this library at runtime. If the install name is just `<absolute/path/to>/foo.dylib`, the executable will run with no problems (as long as no one moved `foo.dylib` from the path reflected by its install name). If the install name is something else, like a relative path, then Darwin looks through a particular set of directories (like `/usr/lib` and `/usr/local/lib`) for the shared library.

It's typically seen as more flexible to just give the install name a relative path (i.e., the install name for `foo.dylib` is simply `./dylib`) so that the library can be found either in system paths or in the same directory as the executable. Cmake does this by default. However, this does not work with Nix because the Nix package directories are not searched at runtime for shared libraries.

For example: say I build `foo.dylib` using cmake in Nix. Next, I successfully compile and link `my_app` to `foo.dylib`. However, when I try to run `my_app`, it'll error out because it can't find the `foo.dylib` at runtime. So, a binary linked to a library built with cmake in Nix will not be found at runtime.

So, another option is to just use full absolute paths as library install names. This makes sense in Nix because we do not expect libraries to move around from their installed locations. The proposed idea I gave above is a hack that forces cmake to do exactly this.

Admittedly, I'm not an expert in Darwin shared library linking, and I could be missing a much simpler solution to this. [Here's a link](http://www.cmake.org/Wiki/CMake_RPATH_handling) that explains how Cmake handles some of this stuff.
