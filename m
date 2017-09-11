From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos,nixpkgs: only build essentials on i686
Date: Mon, 11 Sep 2017 14:13:31 +0000
Message-ID: <27923.c328542020@nixpkgs.nixlore.dev>
In-Reply-To: <27923@nixpkgs.nixlore.dev>
References: <27923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27923#issuecomment-328542020
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Wouldn't it be nice if nix could "partially evaluate" derivations (remove comments, normalize whitespace, substitute non-recursive shell functions, etc) before assigning them a hash.

That *is* done &ndash; the `*.drv` files are quite a lot canonicalized.  With intensional store I expect we could save the propagation of mass rebuilds in case of bit-equal outputs, but that's a far-away dream...

> Another common nix artifact I see frequently: * run one `nix-store --realise`, starts working as expected, * run another one with the same derivation, it starts building something too, I would expect it to wait with "no build slots". 

These cases always wait on my machine, even in case of using distributed builds.  (iff the hashes are the same)

> I'm unsure about a good way to integrate ccache into stdenv myself.

We have `ccacheStdenv`, but I have no idea if it has bitrotten or something.

ccache over NFS could be good, but the build farm currently uses a mix of slaves that aren't co-located, so each compiler invocation would necessarily induce a noticeable latency.  That might not be a problem by itself, but I expect it would be more fragile and we would probably want to increase the load, as much more waiting for network would be expected.

*We might even serve the ccache, similarly to current binary cache. (!!)*
