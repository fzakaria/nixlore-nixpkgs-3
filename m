From: "pSub" <pSub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] spin: 6.4.8 -> 6.4.9
Date: Sat, 19 Jan 2019 10:49:12 +0000
Message-ID: <54298.rc249241754@nixpkgs.nixlore.dev>
In-Reply-To: <54298.patch.6507d48edae6@nixpkgs.nixlore.dev>
References: <54298@nixpkgs.nixlore.dev> <54298.patch.6507d48edae6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54298#discussion_r249241754
X-GitHub-Login: pSub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/analysis/spin/default.nix b/pkgs/development/tools/analysis/spin/default.nix
> @@ -7,15 +7,12 @@ let
> [...]
>  
>    src = fetchurl {
> -    # The homepage is behind CloudFlare anti-DDoS protection, which blocks cURL.
> -    # Dropbox mirror from developers:
> -    # https://www.dropbox.com/sh/fgzipzp4wpo3qc1/AADZPqS4aoR-pjNF6OQXRLQHa
> -    url = "https://www.dropbox.com/sh/fgzipzp4wpo3qc1/AADya1lOBJZDbgWGrUSq-dfHa/spin${url-version}.tar.gz?raw=1";
> -    sha256 = "1rvamdsf0igzpndlr4ck7004jw9x1bg4xyf78zh5k9sp848vnd80";
> +    url = "http://spinroot.com/spin/Src/spin${url-version}.tar.gz";

Are you confident, that we won't run into that CloudFlare DDoS protection again?
