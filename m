From: "whohoho" <whohoho@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mididings package
Date: Thu, 22 Nov 2018 00:25:32 +0000
Message-ID: <50898.rc235572911@nixpkgs.nixlore.dev>
In-Reply-To: <50898.rc235568341@nixpkgs.nixlore.dev>
References: <50898@nixpkgs.nixlore.dev> <50898.rc235568341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50898#discussion_r235572911
X-GitHub-Login: whohoho
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mididings/default.nix b/pkgs/development/python-modules/mididings/default.nix
> @@ -0,0 +1,73 @@
> [...]
> +buildPythonPackage rec {
> +  pname = "mididings";
> +  version = "unstable-2015-11-17";
> +
> +
> +  patches = [ ./0001-add-boost-suffix.patch ];
> +
> +  LIBRARY_PATH="${(pkgs.boost.override {enablePython = true; inherit python; })}/lib";

boost seems to be build without lboost_python by default
