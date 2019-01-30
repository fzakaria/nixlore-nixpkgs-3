From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.qscintilla: enable for python3
Date: Wed, 30 Jan 2019 21:31:48 +0000
Message-ID: <54834.rc252445967@nixpkgs.nixlore.dev>
In-Reply-To: <54834.rc252179430@nixpkgs.nixlore.dev>
References: <54834@nixpkgs.nixlore.dev> <54834.rc252179430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54834#discussion_r252445967
X-GitHub-Login: lsix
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

sip is actually a binding generator tool. Is is not required at runtime. It generates artefacts. I am just not sure if it should go into `nativeBuildInputs` of if `buildInputs` is fine.
