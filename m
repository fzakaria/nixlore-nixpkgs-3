From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Illegal Instruction: 4 on macOS 10.12 Sierra
Date: Sat, 08 Oct 2016 19:59:17 +0000
Message-ID: <17372.c252445111@nixpkgs.nixlore.dev>
In-Reply-To: <17372@nixpkgs.nixlore.dev>
References: <17372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17372#issuecomment-252445111
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthewbauer finding dependencies is some Mach-O-navigating code that's in Nix to find transitive library dependencies of impure things.

I think the `Illegal Instruction: 4` issue in Sierra is caused by our `libSystem.dylib` shenanigans. I'm investigating further but I'm seeing the same thing on my Sierra box now. If I were to guess, some of the weird stuff we were doing with `libSystem` is no longer accepted by the `dyld` on Sierra.
