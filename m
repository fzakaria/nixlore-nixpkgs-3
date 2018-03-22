From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] sasview: init at 4.1.2
Date: Thu, 22 Mar 2018 06:34:17 +0000
Message-ID: <36852.rc176319207@nixpkgs.nixlore.dev>
In-Reply-To: <36852.patch.392def733b61@nixpkgs.nixlore.dev>
References: <36852@nixpkgs.nixlore.dev> <36852.patch.392def733b61@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36852#discussion_r176319207
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/xhtml2pdf/default.nix b/pkgs/development/python-modules/xhtml2pdf/default.nix
> @@ -0,0 +1,33 @@
> +{lib, fetchPypi, buildPythonPackage, html5lib, httplib2, nose, pillow, pypdf2, reportlab}:
> +
> +let
> +  #xhtml2pdf specifically requires version "1.0b10" of html5lib
> +  html5 = html5lib.overrideAttrs( oldAttrs: rec{

We permit only a single version within `python-packages.nix`, so no overriding here.
