From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Orca: init 3.26.0
Date: Wed, 20 Dec 2017 03:06:16 +0000
Message-ID: <32866.rc157928631@nixpkgs.nixlore.dev>
In-Reply-To: <32866.patch.866c511a0afb@nixpkgs.nixlore.dev>
References: <32866@nixpkgs.nixlore.dev> <32866.patch.866c511a0afb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32866#discussion_r157928631
X-GitHub-Login: jtojnar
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

- Import directly `python3Packages` instead of using `pkgs`.
- `buildPythonApplication` should be used instead of `buildPythonPackage`.
- You need to add `format = "other"` to be able to build it.
