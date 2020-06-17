From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maestral: 0.6.4 -> 1.1.0
Date: Wed, 17 Jun 2020 21:29:14 +0000
Message-ID: <88698.rc441844968@nixpkgs.nixlore.dev>
In-Reply-To: <88698.rc441183760@nixpkgs.nixlore.dev>
References: <88698@nixpkgs.nixlore.dev> <88698.rc441183760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88698#discussion_r441844968
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/maestral/default.nix b/pkgs/development/python-modules/maestral/default.nix
> @@ -0,0 +1,54 @@
> +{ stdenv
> +, fetchFromGitHub
> +, python
> +, sdnotify
> +, systemd
> +}:
> +
> +python.pkgs.buildPythonApplication rec {

It was a nice vid to watch, but it didn't cover that issue in particular. I'll keep these things in mind for the future though. The reason this package ended up in the state it was in is mostly because in the 0.6.4 version the maestral package was just a standalone application, so I ended up moving the nix code into python-modules wholesale. And it just worked so I didn't think to look at the other python modules to compare, which was my bad.

Please let me know if I can squash my new commit or if there are any other niggles.
