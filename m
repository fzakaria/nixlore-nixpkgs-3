From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/78] Adding setcap-wrapper functionality to Nix
Date: Tue, 14 Feb 2017 12:34:46 +0000
Message-ID: <16654.rc101024637@nixpkgs.nixlore.dev>
In-Reply-To: <16654.patch.fb6d13c01aa2@nixpkgs.nixlore.dev>
References: <16654@nixpkgs.nixlore.dev> <16654.patch.fb6d13c01aa2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16654#discussion_r101024637
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/wrappers/wrapper.c b/nixos/modules/security/wrappers/wrapper.c
> @@ -0,0 +1,239 @@
> [...]
> +    // Assert we have room for the zero byte, this ensures the path
> +    // isn't being truncated because it's too big for the buffer.
> +    //
> +    // A better way to handle this might be to use something like the
> +    // whereami library (https://github.com/gpakosz/whereami) or a
> +    // loop that resizes the buffer and re-reads the link if the
> +    // contents are being truncated.
> +    assert(selfPathSize < sizeof(selfPath));

Given `-1` in the `readlink` call, this seems to be always true. This is probably a typo when rolling back the most controversial changes.
