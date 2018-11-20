From: "svanderburg" <svanderburg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] autoPatchelfHook: Fixes/improvements for Android SDK emulator
Date: Tue, 20 Nov 2018 20:15:18 +0000
Message-ID: <50802.c440414784@nixpkgs.nixlore.dev>
In-Reply-To: <50802@nixpkgs.nixlore.dev>
References: <50802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50802#issuecomment-440414784
X-GitHub-Login: svanderburg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe I am still having a practical issue while trying to migrate the Android SDK expressions to the autopatchelf hook implementation.

Apparently, to use autoPatchelf, you must refer to the libraries that you want to use (through buildInputs or runtimeDependencies) by providing the Nix store paths of the packages that you want to use. The autopatchelf hook seems to scan the `lib/` sub folders of every Nix store path for the libraries that it needs.

I don't think there is a way to directly refer to library paths (without making an assumption that there is a `lib/` sub folder)? The problem is that the Android SDK also bundles shared libraries residing in weird sub folders inside the same base directory as the executables, e.g. `<basedir>`/lib64`, `<basedir>/lib/qt` etc.

The autopatchelf implementation that I created uses colon separated library paths (as opposed to white space delimited Nix store paths) and can also inspect library sub folders in the same package. Is there also a way to add this kind of flexibility to the autopatchelf hook?

(As a sidenote: my original motivation to use colon separated library paths is that you can use `LD_LIBRARY_PATH` outside a Nix builder environment to automatically make dynamic library references static).

My biggest struggle is to port the expression that patches the Android emulator. It needs external packages, as well as libraries that are bundled with the emulator package itself, as you may probably see while inspecting contents of this file: https://github.com/svanderburg/nix-androidenvtests/blob/nextgen/androidenv/emulator.nix

In the expression, I refer to Nix packages (and use `lib.makeLibraryPath` to compose the paths), but I also specify paths referring to sub directories inside the same package. `autopatchelf` will also inspect these folders for libraries that an executable may need.

Would it also be possible to do something similar with the autoPatchelf command or adjust it in such a way that it can?
