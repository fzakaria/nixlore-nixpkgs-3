From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] firefoxPackages.*: remove unsupported packages, clean up derivation
Date: Sun, 09 Feb 2020 23:02:03 +0000
Message-ID: <79115.rc376824187@nixpkgs.nixlore.dev>
In-Reply-To: <79115.patch.94b2596540cd@nixpkgs.nixlore.dev>
References: <79115@nixpkgs.nixlore.dev> <79115.patch.94b2596540cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79115#discussion_r376824187
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox/common.nix b/pkgs/applications/networking/browsers/firefox/common.nix
> @@ -27,16 +25,14 @@
> [...]
> -, privacySupport ? isTorBrowserLike || isIceCatLike
> +, privacySupport ? false
>  
>  # WARNING: NEVER set any of the options below to `true` by default.
>  # Set to `!privacySupport` or `false`.
>  
>  # webrtcSupport breaks the aarch64 build on version >= 60, fixed in 63.
>  # https://bugzilla.mozilla.org/show_bug.cgi?id=1434589

that comment can go away, too, as we don't have that version in here anymore.
