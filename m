From: "berce" <berce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Orca: init 3.26.0
Date: Wed, 20 Dec 2017 10:48:32 +0000
Message-ID: <32866.rc157991523@nixpkgs.nixlore.dev>
In-Reply-To: <32866.rc157928631@nixpkgs.nixlore.dev>
References: <32866@nixpkgs.nixlore.dev> <32866.rc157928631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32866#discussion_r157991523
X-GitHub-Login: berce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/orca/default.nix b/pkgs/applications/misc/orca/default.nix
> @@ -0,0 +1,74 @@
> [...]
> +, speechdSupport ? true, speechd
> +, brailleSupport ? false, brltty, brlapi ? null
> +, setproctitleSupport ? true, setproctitle
> +, gstreamerSupport ? true, gst_all_1, gst-python
> +}:
> +
> +with lib;
> +#pkgs.python3Packages.buildPythonPackage rec {

I took it one step further and imported `buildPythonApplication`.
`format = "other";` did solve the error about not finding `setyp.py` indeed.
