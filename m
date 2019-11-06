From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] chromium: replace update.nix with Python impl
Date: Wed, 06 Nov 2019 21:47:44 +0000
Message-ID: <72932.rc343345343@nixpkgs.nixlore.dev>
In-Reply-To: <72932.rc343322507@nixpkgs.nixlore.dev>
References: <72932@nixpkgs.nixlore.dev> <72932.rc343322507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72932#discussion_r343345343
X-GitHub-Login: aszlig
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

Addendum to that and to explain the reason for the `builtins.tryEval (builtins.fetchurl url)` hack:

The old updater not only checked the main omahaproxy URL but also  `http://omahaproxy.appspot.com/history` and whenever a given tarball doesn't exist in the main URL, the updater would walk back the history until it finds a version where the tarball actually exists. 

This is done only via a `curl -I` (HTTP HEAD) request and is used to get an overview of all the latest versions that *actually* exist in the upstream bucket.

Only the result of this is compared against the existing `upstream-info.nix`, so that the updater always produced a valid result of the latest *available* versions, even if some upstream tarballs are non-existing.
