From: "vstinner" <vstinner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hachoir: init at 3.1.1
Date: Thu, 03 Oct 2019 22:35:03 +0000
Message-ID: <70354.rc331281744@nixpkgs.nixlore.dev>
In-Reply-To: <70354.patch.bd7b1aa4e207@nixpkgs.nixlore.dev>
References: <70354@nixpkgs.nixlore.dev> <70354.patch.bd7b1aa4e207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70354#discussion_r331281744
X-GitHub-Login: vstinner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hachoir/default.nix b/pkgs/development/python-modules/hachoir/default.nix
> @@ -0,0 +1,32 @@
> +{ lib
> +, buildPythonPackage
> +, fetchPypi
> +, urwid
> +, wxPython_4_0

Does Nix support optional/recommended dependencies? wxPython is only needed for hachoir-wx. Most hachoir programs are text-only, to be used in the command line.
