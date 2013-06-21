From: "viric" <viric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curl: add certificate package
Date: Fri, 21 Jun 2013 06:59:18 +0000
Message-ID: <659.c19801117@nixpkgs.nixlore.dev>
In-Reply-To: <659@nixpkgs.nixlore.dev>
References: <659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/659#issuecomment-19801117
X-GitHub-Login: viric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In NixOS, we simply have these env vars defined:

CURL_CA_BUNDLE=/etc/ssl/certs/ca-bundle.crt
GIT_SSL_CAINFO=/etc/ssl/certs/ca-bundle.crt
OPENSSL_X509_CERT_FILE=/etc/ssl/certs/ca-bundle.crt

And all works, with the bundle prepared by nixos at /etc.

On Thu, Jun 20, 2013 at 06:28:35PM -0700, lovek323 wrote:

> I&#39;ve done this so I can use curl to get content from sites using HTTPS without passing either `--insecure` or `--cacert` (which I can&#39;t do without modifying code when using php&#39;s curl extension). This may not be the best way to go about it, so I&#39;m more than happy to hear your suggestions.
> You can merge this Pull Request by running:
> 
>   git pull https://github.com/lovek323/nixpkgs curl
> 
> Or you can view, comment on it, or merge it online at:
> 
>   https://github.com/NixOS/nixpkgs/pull/659
> 
> -- Commit Summary --
> - curl: add certificate package
> 
> -- File Changes --
> 
> ```
> A pkgs/tools/networking/curl/cacert.pem (3895)
> M pkgs/tools/networking/curl/default.nix (36)
> ```
> 
> -- Patch Links --
> 
> https://github.com/NixOS/nixpkgs/pull/659.patch
> https://github.com/NixOS/nixpkgs/pull/659.diff
