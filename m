From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nbstripout: init at 0.3.0
Date: Mon, 08 May 2017 07:38:18 +0000
Message-ID: <25609.rc115188911@nixpkgs.nixlore.dev>
In-Reply-To: <25609.patch.4a89ab35eef0@nixpkgs.nixlore.dev>
References: <25609@nixpkgs.nixlore.dev> <25609.patch.4a89ab35eef0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25609#discussion_r115188911
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cram/default.nix b/pkgs/development/python-modules/cram/default.nix
> @@ -0,0 +1,56 @@
> +{lib, buildPythonPackage, fetchPypi, coverage, bash, which, writeText}:
> +
> +let
> +
> +  # A patch to fix /bin/bash in one unit test. Need to create this patch
> +  # dynamically instead of using static patch file because the patch requires
> +  # the path to bash.
> +  bashPatch = writeText "bash.patch" ''

you could use `substituteInPlace` in the `postPatch` phase/hook.
