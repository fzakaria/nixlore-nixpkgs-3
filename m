From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Fix several broken python packages
Date: Mon, 30 Dec 2019 04:17:04 +0000
Message-ID: <76661.rc361896213@nixpkgs.nixlore.dev>
In-Reply-To: <76661.patch.944943bce42f@nixpkgs.nixlore.dev>
References: <76661@nixpkgs.nixlore.dev> <76661.patch.944943bce42f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76661#discussion_r361896213
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/qutip/default.nix b/pkgs/development/python-modules/qutip/default.nix
> @@ -1,29 +1,47 @@
> [...]
> -  meta = with stdenv.lib; {
> +  checkInputs = [
> +    nose
> +  ];
> +
> +  checkPhase = ''
> +    pushd dist
> +    HOME=$(mktemp -d) nosetests qutip

nix already provides this
```suggestion
    HOME=$TMPDIR nosetests qutip
```
