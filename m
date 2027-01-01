From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/40] python3Packages.openai: 2.53.0 -> 3.14.1
Date: Fri, 01 Jan 2027 20:07:55 +0000
Message-ID: <564353.rc5118655230@nixpkgs.nixlore.dev>
In-Reply-To: <564353.patch.5e244f0bdae0@nixpkgs.nixlore.dev>
References: <564353@nixpkgs.nixlore.dev> <564353.patch.5e244f0bdae0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564353#discussion_r5118655230
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tsfresh/default.nix b/pkgs/development/python-modules/tsfresh/default.nix
> @@ -3,79 +3,97 @@
> [...]
> +
> +  build-system = [
>      setuptools
> -    requests
> +  ];
> +
> +  # Upstream doesn't supply a version field anywhere, so patching it is out of the question.
> +  dontCheckPythonMetadata = true;

It would definitely have been possible to patch. The next update switches to setuptools-scm, which automatically sets the correct version: https://github.com/blue-yonder/tsfresh/pull/1162
