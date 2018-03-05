From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linkchecker: 9.3 -> 9.3.1
Date: Mon, 05 Mar 2018 15:02:50 +0000
Message-ID: <36228.rc172214846@nixpkgs.nixlore.dev>
In-Reply-To: <36228.rc172213794@nixpkgs.nixlore.dev>
References: <36228@nixpkgs.nixlore.dev> <36228.rc172213794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36228#discussion_r172214846
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/linkchecker/default.nix b/pkgs/tools/networking/linkchecker/default.nix
> @@ -1,23 +1,50 @@
> [...]
> -  src = fetchurl {
> -    url = "mirror://pypi/L/LinkChecker/${name}.tar.gz";
> -    sha256 = "0v8pavf0bx33xnz1kwflv0r7lxxwj7vg3syxhy2wzza0wh6sc2pf";
> +  # the original repository is abandoned, development is now happening here:
> +  src = fetchFromGitHub {
> +    owner = "linkcheck";
> +    repo = "linkchecker";
> +    rev = "v${version}";

No that should stay as it is.
The two major  advantages of having `pname` and `version` are
- we can use `fetchPypi` which expects `pname` and `version` (without a "v" prefix most of the time)
- easier overriding because we do not need to override `name` nor `pname`
