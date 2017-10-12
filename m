From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] translate-toolkit: Init at 2.2.5
Date: Thu, 12 Oct 2017 11:12:14 +0000
Message-ID: <30307.rc144258498@nixpkgs.nixlore.dev>
In-Reply-To: <30307@nixpkgs.nixlore.dev>
References: <30307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30307#discussion_r144258498
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/translate-toolkit/default.nix b/pkgs/tools/misc/translate-toolkit/default.nix
> @@ -0,0 +1,31 @@
> +{ stdenv, fetchFromGitHub, python3Packages, makeWrapper }:
> +
> +python3Packages.buildPythonApplication rec{

We don't store python applications here, as we we build `pythonPackages` against multiple python versions.
Please change to `buildPythonLibrary` here and remove the `python3Packages` prefix.
