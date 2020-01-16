From: "arcnmx" <arcnmx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geckodriver: 0.22.0 -> 0.26.0
Date: Thu, 16 Jan 2020 16:55:06 +0000
Message-ID: <77802.rc367535302@nixpkgs.nixlore.dev>
In-Reply-To: <77802.rc367521814@nixpkgs.nixlore.dev>
References: <77802@nixpkgs.nixlore.dev> <77802.rc367521814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77802#discussion_r367535302
X-GitHub-Login: arcnmx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/geckodriver/default.nix b/pkgs/development/tools/geckodriver/default.nix
> @@ -1,26 +1,30 @@
> [...]
> +    # Source revisions are noted alongside the binary releases:
> +    # https://github.com/mozilla/geckodriver/releases
> +    rev = "e9783a644016aa9b317887076618425586730d73";
> +  in (fetchzip {
> +    url = "https://hg.mozilla.org/mozilla-central/archive/${rev}.zip/testing";
> +    sha256 = "0m86hqyq1jrr49jkc8mnlmx4bdq281hyxhcrrzacyv20nlqwvd8v";
> +  }).overrideAttrs (_: {
> +    unpackCmd = "unzip $curSrc";

There might be a better way to do this? This is here because [unpack phases choose the command based on file extension](https://github.com/NixOS/nixpkgs/blob/master/pkgs/tools/archivers/unzip/setup-hook.sh) and `fetchzip` as far as I know doesn't provide a way to change the filename.
