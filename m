From: "fare" <fare@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Programs using gdk_pixbuf 2.38 crash with 2.36 loaders from system
Date: Fri, 15 Mar 2019 20:25:19 +0000
Message-ID: <54278.c473429551@nixpkgs.nixlore.dev>
In-Reply-To: <54278@nixpkgs.nixlore.dev>
References: <54278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54278#issuecomment-473429551
X-GitHub-Login: fare
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`qiv` is segfaulting when trying to load a jpeg, and as suspected I `git bisect`ed the error down to `commit b9d77e9f518cb2986c093ee53250ec284d855c8a gdk_pixbuf: 2.36.12 → 2.38.0`.

This bug also affects the `19.03` release.

This may or may not explain why chromium is also very unstable in `19.03`.

[My apologies if this is not the same issue. In that case, please tell me, I'll open a new issue.]
