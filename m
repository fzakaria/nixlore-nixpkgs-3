From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: setuid-wrapper: simplify readlink logic
Date: Wed, 07 Mar 2018 16:57:56 +0000
Message-ID: <35893.rc172911337@nixpkgs.nixlore.dev>
In-Reply-To: <35893.rc172908793@nixpkgs.nixlore.dev>
References: <35893@nixpkgs.nixlore.dev> <35893.rc172908793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35893#discussion_r172911337
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/wrappers/wrapper.c b/nixos/modules/security/wrappers/wrapper.c
> @@ -161,22 +162,28 @@ static int make_caps_ambient(const char *selfPath)
> [...]
> -    // loop that resizes the buffer and re-reads the link if the
> -    // contents are being truncated.
> -    assert(selfPathSize < sizeof(selfPath));
> +    // I don't think it's possible for the link contents to change
> +    // between opening a symlink fd and readlinkat on it, so this is
> +    // probably not necessary. Doubly so since this is /proc/self/exe,
> +    // not a normal symlink. But it's trivial to check.
> +    assert(selfPathSize < selfPathCap);

Just in case there were not enough ways to start a heap walk… Missed that, yes, my bad.
