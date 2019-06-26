From: "georgyo" <georgyo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] NTPSec
Date: Wed, 26 Jun 2019 19:20:25 +0000
Message-ID: <63821.rc297827728@nixpkgs.nixlore.dev>
In-Reply-To: <63821.rc297802736@nixpkgs.nixlore.dev>
References: <63821@nixpkgs.nixlore.dev> <63821.rc297802736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63821#discussion_r297827728
X-GitHub-Login: georgyo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/ntpsec/default.nix b/pkgs/tools/networking/ntpsec/default.nix
> @@ -0,0 +1,73 @@
> [...]
> +  nativeBuildInputs = [ pkgconfig wafHook gnum4
> +    asciidoc docbook_xsl libxslt
> +    python pythonPackages.wrapPython
> +  ];
> +
> +  buildInputs = [ libbsd libcap bison openssl_1_1 python ]
> +    ++ lib.optional withSeccomp libseccomp
> +    ++ lib.optional stdenv.isLinux pps-tools;

This was copying the how it was done in ntp, the check is done in all-packages.nix. I am not sure why it was done this way, but indeed if I try doing it the way you suggest libcap does not get linked. I cannot explain why it does not get linked if configured this way.

Commit 458c8381e03b is what changes where this gets checked for ntp. However it's commit message is lacking as it implies only a version bump.
