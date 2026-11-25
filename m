From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kodi: 21.2 -> 22.0
Date: Wed, 25 Nov 2026 16:50:08 +0000
Message-ID: <592915.rc4698001137@nixpkgs.nixlore.dev>
In-Reply-To: <592915.patch.e436ce2586e9@nixpkgs.nixlore.dev>
References: <592915@nixpkgs.nixlore.dev> <592915.patch.e436ce2586e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592915#discussion_r4698001137
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261125165008.J1qF6VlE0fwpX5U8-mjF09s00TWq1AQGuwueZrWk08s@z>

> diff --git a/pkgs/applications/video/kodi/unwrapped.nix b/pkgs/applications/video/kodi/unwrapped.nix
> @@ -144,25 +146,19 @@ let
> [...]
>    # We can build these externally but FindLibDvd.cmake forces us to build it
>    # them, so we currently just use them for the src.
> -  libdvdcss = fetchFromGitHub {
> -    owner = "xbmc";
> -    repo = "libdvdcss";
> -    rev = "1.4.3-Next-Nexus-Alpha2-2";
> -    hash = "sha256-CJMGH50mNAkovccNcol5ArF3zUnZKfbVB9EXyQgu5k4=";
> +  libdvdcss = fetchzip {

I couldn't find appropriate commits for these repos in the xbmc forks. I found these URLs by following error messages. Is this ok? Should I reach out to upstream about this?
