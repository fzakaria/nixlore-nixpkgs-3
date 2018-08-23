From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] faustlive: init at 2017-12-05
Date: Thu, 23 Aug 2018 21:17:04 +0000
Message-ID: <45493.rc212460307@nixpkgs.nixlore.dev>
In-Reply-To: <45493.patch.7ef0a74d1b80@nixpkgs.nixlore.dev>
References: <45493@nixpkgs.nixlore.dev> <45493.patch.7ef0a74d1b80@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45493#discussion_r212460307
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/faust/faustlive.nix b/pkgs/applications/audio/faust/faustlive.nix
> @@ -0,0 +1,48 @@
> [...]
> +    buildInputs = [
> +        llvm gnumake qt48Full libqrencode libmicrohttpd libjack2 faust curl bc alsaLib gnused coreutils which
> +    ]; 
> +
> +    makeFlags = [ "PREFIX=$(out)" ];
> +
> +    buildPhase = '' 
> +        substituteInPlace Build/Linux/buildversion --replace "#!/bin/bash" ""

It can be rewritten as 

> preBuild = "patchShebangs Build/Linux/buildversion";
