From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/9]_meson:_0.46.1_=E2=86=92_0.48.2?=
Date: Tue, 23 Oct 2018 16:58:27 +0000
Message-ID: <46020.c432331720@nixpkgs.nixlore.dev>
In-Reply-To: <46020@nixpkgs.nixlore.dev>
References: <46020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46020#issuecomment-432331720
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I'm seeing two ways to deal with this (as not adding stuff with `ld-wrapper` doesn't work, I missed the `split` -> `join` logic there):

1. Fixing the strip logic so that any reference to eg. `gcc` gets cleaned out properly. For instance are we only getting the problem when we have something like this `ix/store/hash-gcc-*`, while `/nix/store/hash-gcc-*` gets taken care of correctly? If so that might be fixable.

2. Null out the end of the RPATH that `ld-wrapper` adds, after meson copies it to the start. In that case we would need to somehow know the length of the stuff `ld-wrapper` adds.
