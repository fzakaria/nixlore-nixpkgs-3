From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] unigine-valley: refactor
Date: Wed, 11 Jan 2017 22:49:59 +0000
Message-ID: <21202.c272020981@nixpkgs.nixlore.dev>
In-Reply-To: <21202@nixpkgs.nixlore.dev>
References: <21202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21202#issuecomment-272020981
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Late to the party but of possible interest to later changes:

1. You can use `"$(cat $NIX_CC/nix-support/dynamic-linker)`, for example: `patchelf --interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)"`;
2. If you do not add `mesa_noglu` to the library path it should work as is. On NixOS this is handled with `LD_LIBRARY_PATH`. On conventional Linux `libGL.so.1` is found in standard system library paths. So is for macOS, I believe;

EDIT: Actually I'm not sure at all how things on macOS are, but they don't have `libGL.so` and don't even use ELF. I don't think you can make your expression compatible with macOS without a completely different version.
