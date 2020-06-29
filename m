From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] djvulibre: add {lib, man} outputs
Date: Mon, 29 Jun 2020 11:17:16 +0000
Message-ID: <70040.c651047548@nixpkgs.nixlore.dev>
In-Reply-To: <70040@nixpkgs.nixlore.dev>
References: <70040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70040#issuecomment-651047548
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Anton-Latukha is correct that there is no such practice of putting `out` last at the moment (it will be used a fallback output no matter the position). The only location that matters is the first output, which will be used as a default output when interpolating the package in a string. (e.g. `"${djvulibre}/bin"`), so the output containing primary executables should be first. Typically this is either `out`, or `bin`, if available, as you note.

Though, it is somewhat uncommon to have all of `out`, `bin` and `lib`. Usually a package is either primarily a library and then `out` is used instead of `lib`, or it is primarily a program and then `out` is used instead of `bin`. If there are all three, `out` will likely be almost empty. If this is intentional, it might be a good idea to add a comment explaining the outputs, see for example:

https://github.com/NixOS/nixpkgs/blob/e0f4ee72bc08beb30b840d662b2ded5a9b0888a3/pkgs/os-specific/linux/firmware/fwupd/default.nix#L103-L106
