From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] firefox: refactor, add options; tor-browser: package a version directly usable via nix
Date: Sun, 09 Apr 2017 10:52:02 +0000
Message-ID: <24733.rc110538258@nixpkgs.nixlore.dev>
In-Reply-To: <24733.patch.471acd21d8b0@nixpkgs.nixlore.dev>
References: <24733@nixpkgs.nixlore.dev> <24733.patch.471acd21d8b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24733#discussion_r110538258
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox/common.nix b/pkgs/applications/networking/browsers/firefox/common.nix
> @@ -0,0 +1,229 @@
> [...]
> +# requests with your location data to Google (unless you change
> +# about:config or disable geolocationSupport), but you won't be able
> +# to geolocate yourself using Google's service. That's right, Mozilla
> +# and Google care about your privacy.
> +, googleAPISupport ? geolocationSupport
> +
> +# Whenever to send core dumps to Mozilla (via Google server).
> +, crashreportedSupport ? false

`crashreported` -> `crashreporter`.
