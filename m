From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maxima: add various fixes, re-add ecl support
Date: Thu, 12 Apr 2018 08:55:48 +0000
Message-ID: <38812.rc181009673@nixpkgs.nixlore.dev>
In-Reply-To: <38812.rc180976636@nixpkgs.nixlore.dev>
References: <38812@nixpkgs.nixlore.dev> <38812.rc180976636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38812#discussion_r181009673
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/maxima/default.nix b/pkgs/applications/science/math/maxima/default.nix
> @@ -11,15 +11,17 @@ let
>        (stdenv.lib.filter (x: x != null) [ sbcl ecl rlwrap tk gnuplot ]);
>  in
>  stdenv.mkDerivation ({
> +  inherit version;

I use it in another package to locate the fas file:

```
MAXIMA_FAS="${maxima-ecl}/lib/maxima/${maxima-ecl.version}/binary-ecl/maxima.fas";
```

Also I think its a nice de-facto standard to seperate version and name metadata, even if nix doesn't use it.
