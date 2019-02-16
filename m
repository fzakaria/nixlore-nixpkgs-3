From: "Twey" <Twey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GHC panic on darwin when building the static library of packages that depend on packages that link with libc++
Date: Sat, 16 Feb 2019 14:34:02 +0000
Message-ID: <55848.c464351695@nixpkgs.nixlore.dev>
In-Reply-To: <55848@nixpkgs.nixlore.dev>
References: <55848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55848#issuecomment-464351695
X-GitHub-Login: Twey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthewbauer Yes, my point is that if you don't support linker scripts you're never going to get transparent static linking of `libc++` anyway, because it has a private dependency. So you might as well just not use the linker script and manually make `extra-libraries: c++_static, c++abi`… or use an external tool like `pkg-config` to abstract over it for you. I don't know how people normally statically link `libc++` on Darwin; perhaps there's some ld64 equivalent of linker scripts or some other standard external tool? It might also just be that Clang special-cases it, in which case GHC is on its own.
