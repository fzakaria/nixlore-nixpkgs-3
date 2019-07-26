From: "deliciouslytyped" <deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python: wxPython: init at 4.0.6
Date: Fri, 26 Jul 2019 00:55:10 +0000
Message-ID: <64047.rc307553847@nixpkgs.nixlore.dev>
In-Reply-To: <64047.rc299364493@nixpkgs.nixlore.dev>
References: <64047@nixpkgs.nixlore.dev> <64047.rc299364493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64047#discussion_r307553847
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/wxPython/4.0.nix b/pkgs/development/python-modules/wxPython/4.0.nix
> @@ -22,14 +35,43 @@ buildPythonPackage rec {
> [...]
> +        ("gdk",        "${wxGTK.gtk}/lib/libgtk-x11-2.0.so"),
> +        ("pangocairo", "${pango.out}/lib/libpangocairo-1.0.so"),
> +        ("appsvc",     None)
> +      ]}'
> +  '';
> +
> +  buildPhase = ''
> +  python build.py -v --use_syswx dox etg --nodoc sip build_py

The one time I had an error like that I think something was wrong with how PYTHONPATH was set up (determined by comparing the failing version to something else maybe?), but I don't think I spent the time to figure it out.
