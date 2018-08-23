From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] faustlive: init at 2017-12-05
Date: Thu, 23 Aug 2018 19:18:59 +0000
Message-ID: <45493.rc212427099@nixpkgs.nixlore.dev>
In-Reply-To: <45493.patch.7ef0a74d1b80@nixpkgs.nixlore.dev>
References: <45493@nixpkgs.nixlore.dev> <45493.patch.7ef0a74d1b80@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45493#discussion_r212427099
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/faust/faustlive.nix b/pkgs/applications/audio/faust/faustlive.nix
> @@ -0,0 +1,48 @@
> [...]
> +    version = "2017-12-05";
> +    src = fetchgit {
> +        url = "git://github.com/grame-cncm/faustlive.git";
> +        rev = "281fcb852dcd94f8c57ade1b2a7a3937542e1b2d";
> +        sha256 = "0sw44yd9928rid9ib0b5mx2x129m7zljrayfm6jz6hrwdc5q3k9a";
> +    };
> +
> +    meta = with stdenv.lib; {

`meta` is supposed to be the _last_ thing in the derivation.
