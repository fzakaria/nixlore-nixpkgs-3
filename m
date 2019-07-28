From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python: wxPython: init at 4.0.6
Date: Sun, 28 Jul 2019 17:05:51 +0000
Message-ID: <64047.rc308009882@nixpkgs.nixlore.dev>
In-Reply-To: <64047.rc299364493@nixpkgs.nixlore.dev>
References: <64047@nixpkgs.nixlore.dev> <64047.rc299364493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64047#discussion_r308009882
X-GitHub-Login: lopsided98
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

I worked on my own version of this PR a while ago, and was able to get `bdist_wheel` working using this: https://github.com/lopsided98/nixpkgs/commit/47786de202c4637e3e60db617f04c1fd19e05030#diff-5dbc383e8d8890c6c54121d966199558R31
