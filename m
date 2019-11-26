From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python-packages.pyswip: init at 0.2.9
Date: Tue, 26 Nov 2019 21:46:29 +0000
Message-ID: <72803.rc350996142@nixpkgs.nixlore.dev>
In-Reply-To: <72803.patch.bf8834ff7e77@nixpkgs.nixlore.dev>
References: <72803@nixpkgs.nixlore.dev> <72803.patch.bf8834ff7e77@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72803#discussion_r350996142
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyswip/default.nix b/pkgs/development/python-modules/pyswip/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +  propagatedNativeBuildInputs = [ swiProlog ];
> +  checkInputs = [ pytest pytestcov ];
> +  postFixup = ''
> +  set -o pipefail -o errexit
> +  path="$(python -c 'import pyswip.core; print(pyswip.core._path)')"
> +  home_dir="$(python -c 'import pyswip.core; print(pyswip.core.SWI_HOME_DIR)')"
> +  find $out -name core.py | xargs -n 1 sed -i "s:(_path, SWI_HOME_DIR) = _findSwipl():(_path, SWI_HOME_DIR) = ('$path', '$home_dir'):"

do you mind do this as part of the patchPhase? like:

```
postPatch = ''
  substituteInplace pyswip/core.py \
    --replace "(_path, SWI_HOME_DIR) = _findSwipl()" "_path, SWI_HOME_DIR) = ('${swiProlog}/bin', '${swiProlog}')"
'';
```
I'm assuming this interacts with the swiprolog package
