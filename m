From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] meson: set multiple output dirs in setup hook
Date: Sun, 28 Jul 2019 21:09:35 +0000
Message-ID: <36326.c515795376@nixpkgs.nixlore.dev>
In-Reply-To: <36326@nixpkgs.nixlore.dev>
References: <36326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36326#issuecomment-515795376
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm afraid we have a general meson problem here; according to [docs](https://mesonbuild.com/Builtin-options.html#universal-options):
> Installation options are all relative to the prefix, except [...adjustments not much relevant to us]

I wonder how this has been working so far? It feels like I'm missing something.  If not, maybe we could use relative paths like `--libdir=../$hash-$pname-$version/lib` but those would be a bit more difficult to code.

What brought me here: https://github.com/NixOS/nixpkgs/pull/65095 /cc @worldofpeace
