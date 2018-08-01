From: "acowley" <acowley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Amdgpu driver with newest kernel has no display at all
Date: Wed, 01 Aug 2018 14:15:53 +0000
Message-ID: <44183.c409590280@nixpkgs.nixlore.dev>
In-Reply-To: <44183@nixpkgs.nixlore.dev>
References: <44183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44183#issuecomment-409590280
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was completely wrong: @vcunat's suggestion fixed things for me. I mistakenly put the override in my user's `packageOverrides`, but putting it in my system configuration got things working again for me. Thank you!

@corngood I did briefly try, but it is challenging since the repo structure has changed so much; see [here](https://bugs.freedesktop.org/show_bug.cgi?id=105287). The `xorgserver` build fails quite quickly due to an insufficiently new `randrproto`, but to get that I think we'd need to change to use the `xorgproto` mono-repository. This will ultimately simplify things, but it's more than a version bump for the packaging.
