From: "ixmatus" <ixmatus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: setuid-wrapper: simplify readlink logic
Date: Wed, 07 Mar 2018 15:45:39 +0000
Message-ID: <35893.rc172885612@nixpkgs.nixlore.dev>
In-Reply-To: <35893.patch.dffa3d2b1f2f@nixpkgs.nixlore.dev>
References: <35893@nixpkgs.nixlore.dev> <35893.patch.dffa3d2b1f2f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35893#discussion_r172885612
X-GitHub-Login: ixmatus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/wrappers/wrapper.c b/nixos/modules/security/wrappers/wrapper.c
> @@ -161,22 +162,25 @@ static int make_caps_ambient(const char *selfPath)
> [...]
>      //
> -    // A better way to handle this might be to use something like the
> -    // whereami library (https://github.com/gpakosz/whereami) or a
> -    // loop that resizes the buffer and re-reads the link if the
> -    // contents are being truncated.
> -    assert(selfPathSize < sizeof(selfPath));
> +    // This probably isn't possible with readlinkat following fstat, but not hard to check...
> +    assert(selfPathSize < selfPathCap);

I agree, given that we are sizing `selfPathCap` correctly this code path is unlikely to be hit since we do not need to be concerned about truncation. I also think it is fine to leave the check in here.

However, would it be too much trouble to explain this a bit more in the comment?
