From: "ixmatus" <ixmatus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/78] Adding setcap-wrapper functionality to Nix
Date: Thu, 26 Jan 2017 09:47:49 +0000
Message-ID: <16654.rc97959311@nixpkgs.nixlore.dev>
In-Reply-To: <16654.rc97946868@nixpkgs.nixlore.dev>
References: <16654@nixpkgs.nixlore.dev> <16654.rc97946868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16654#discussion_r97959311
X-GitHub-Login: ixmatus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/permissions-wrappers/permissions-wrapper.c b/nixos/modules/security/permissions-wrappers/permissions-wrapper.c
> @@ -0,0 +1,224 @@
> [...]
> +
> +    // Make sure the program we're wrapping is non-zero
> +    assert(stR.st_size > 0);
> +
> +    // Read the capabilities set on the file and raise them in to the
> +    // Ambient set so the program we're wrapping receives the
> +    // capabilities too!
> +    assert(!make_caps_ambient(selfPath));

Please see newer commits - this code you commented on was incomplete. I'd like your feedback on what I've now chosen to do.
