From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Does nixos have libicu-dev?
Date: Sun, 14 Jul 2024 08:33:07 +0000
Message-ID: <43555.c2227258142@nixpkgs.nixlore.dev>
In-Reply-To: <43555@nixpkgs.nixlore.dev>
References: <43555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43555#issuecomment-2227258142
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure about C# but if it just does `dlopen <https://www.man7.org/linux/man-pages/man3/dlopen.3.html>("libicui18n.so")`,  you will either need to do one of the following:
- patch the program to use the full path to the library ([example](https://github.com/NixOS/nixpkgs/blob/63efb7440ad36ef900e351e9575838623f4c3862/pkgs/development/compilers/dotnet/vmr.nix#L264-L267))
- add it to `DT_RUNPATH`[example](https://github.com/NixOS/nixpkgs/blob/63efb7440ad36ef900e351e9575838623f4c3862/pkgs/development/compilers/dotnet/build-dotnet.nix#L127-L132)  (only applicable to ELF programs)
- set `LD_LIBRARY_PATH` at runtime (e.g. [using a wrapper](https://github.com/NixOS/nixpkgs/blob/63efb7440ad36ef900e351e9575838623f4c3862/pkgs/tools/video/recyclarr/default.nix#L66-L68)).
