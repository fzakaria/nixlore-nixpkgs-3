From: "vaibhavsagar" <vaibhavsagar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.notebook: cleanup
Date: Thu, 22 Mar 2018 12:51:02 +0000
Message-ID: <37615.rc176407604@nixpkgs.nixlore.dev>
In-Reply-To: <37615.rc176357800@nixpkgs.nixlore.dev>
References: <37615@nixpkgs.nixlore.dev> <37615.rc176357800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37615#discussion_r176407604
X-GitHub-Login: vaibhavsagar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/notebook/default.nix b/pkgs/development/python-modules/notebook/default.nix
> @@ -44,8 +44,8 @@ buildPythonPackage rec {
>    # disable warning_filters
>    preCheck = lib.optionalString (!isPy3k) ''
>      echo "" > setup.cfg

Yup, it seems to fail when building with Python 2. I've opened #37620.
