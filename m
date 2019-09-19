From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] webmacs: init at version 0.8
Date: Thu, 19 Sep 2019 11:38:16 +0000
Message-ID: <69088.rc326126961@nixpkgs.nixlore.dev>
In-Reply-To: <69088.patch.bcecdd5822c3@nixpkgs.nixlore.dev>
References: <69088@nixpkgs.nixlore.dev> <69088.patch.bcecdd5822c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69088#discussion_r326126961
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/webmacs/default.nix b/pkgs/applications/networking/browsers/webmacs/default.nix
> @@ -0,0 +1,83 @@
> [...]
> +, lib
> +, python3Packages
> +, fetchFromGitHub
> +}:
> +
> +let py3pk = python3Packages; in
> +
> +pkgs.python3.pkgs.buildPythonApplication rec {

Think this should be `python3Package.buildPythonApplication`
