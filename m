From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: freetype: include/freetype2 symlink
Date: Tue, 01 Nov 2016 18:04:06 +0000
Message-ID: <20035.c257643584@nixpkgs.nixlore.dev>
In-Reply-To: <20035@nixpkgs.nixlore.dev>
References: <20035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20035#issuecomment-257643584
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It adds another possible include path-set, and the original one remains intact (only goes through one symlink). It was done to fix builds of other packages; I don't remember any breakage because of it.

It helped in packages that don't add `-I` paths correctly (e.g. as given by `pkg-config` invocation) and still include without the `<freetype2/...>` prefix. Our hooks only add `-I${package}/include` and not one level lower... Some our expressions just solve it by directly extending the CFLAGS explicitly, but that can be tedious.

Maybe it isn't much useful anyway, which would be seen by starting a Hydra jobset without `flattenInclude` to see how many builds break. (But currently my personal motivation to explore that isn't very high, given lack of knowledge of any real problem caused by it.)
