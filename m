From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] chromium: replace update.nix with Python impl
Date: Sat, 06 Jun 2020 12:02:59 +0000
Message-ID: <72932.rc436263276@nixpkgs.nixlore.dev>
In-Reply-To: <72932.rc343322507@nixpkgs.nixlore.dev>
References: <72932@nixpkgs.nixlore.dev> <72932.rc343322507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72932#discussion_r436263276
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/chromium/update.py b/pkgs/applications/networking/browsers/chromium/update.py
> @@ -0,0 +1,51 @@
> [...]
> +from os.path import dirname
> +from urllib.request import urlopen
> +
> +DEB_URL = "https://dl.google.com/linux/chrome/deb/pool/main/g"
> +BUCKET_URL = "https://commondatastorage.googleapis.com/chromium-browser-official";
> +
> +def nix_prefetch_url(url, hash="sha256"):
> +    out = subprocess.check_output(["nix-prefetch-url", "--type", hash, url])

Shouldn't `nix-prefetch-url` return an error if the url to be fetched shows a 404?

Other than that, yeah, the updater could be extended to also probe `http://omahaproxy.appspot.com/history` (and we'd need to add this to the `src` attribute too)
