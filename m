From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.qscintilla: enable for python3
Date: Wed, 30 Jan 2019 22:55:28 +0000
Message-ID: <54834.rc252472610@nixpkgs.nixlore.dev>
In-Reply-To: <54834.rc252179430@nixpkgs.nixlore.dev>
References: <54834@nixpkgs.nixlore.dev> <54834.rc252179430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54834#discussion_r252472610
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/qscintilla-qt5/default.nix b/pkgs/development/python-modules/qscintilla-qt5/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +
> +buildPythonPackage rec {
> +  pname = "qscintilla";
> +  version = qscintillaCpp.version;
> +  src = qscintillaCpp.src;
> +  format = "other";
> +
> +  buildInputs = [ lndir qscintillaCpp sip ];

I'm still not sure about that since I don't know anything about cross-compiling Python packages.
