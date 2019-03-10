From: "bkchr" <bkchr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox: Fixes build with rust 1.33
Date: Sun, 10 Mar 2019 17:13:53 +0000
Message-ID: <57175.rc264048794@nixpkgs.nixlore.dev>
In-Reply-To: <57175.rc264047178@nixpkgs.nixlore.dev>
References: <57175@nixpkgs.nixlore.dev> <57175.rc264047178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57175#discussion_r264048794
X-GitHub-Login: bkchr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox/common.nix b/pkgs/applications/networking/browsers/firefox/common.nix
> @@ -92,6 +92,15 @@ let
> [...]
> +      url = "https://hg.mozilla.org/mozilla-central/raw-rev/f63ebd7e9e28";
> +      sha256 = "0xmms4f3qxp6wfr76bqp8ymk14ksf86mmiwm2ka540zwqzhrc24b";
> +    })
> +    (fetchpatch {
> +      url = "https://hg.mozilla.org/mozilla-central/raw-rev/4f2e84dc490d";
> +      sha256 = "18ba9riwplchii60664j2shydb19s2gyd3jldr1225bqj3wky521";
> +    })
> +    ./fix-build-with-rust-1.33.patch

I needed to adapt this patch, because the original did not apply.
