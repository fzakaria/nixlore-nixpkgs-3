From: "ixmatus" <ixmatus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/78] Adding setcap-wrapper functionality to Nix
Date: Tue, 14 Feb 2017 13:36:22 +0000
Message-ID: <16654.rc101035087@nixpkgs.nixlore.dev>
In-Reply-To: <16654.rc101024637@nixpkgs.nixlore.dev>
References: <16654@nixpkgs.nixlore.dev> <16654.rc101024637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16654#discussion_r101035087
X-GitHub-Login: ixmatus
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

Good catch, not a typo from the rollback, it was there when I addressed your previous comment. Thanks.
