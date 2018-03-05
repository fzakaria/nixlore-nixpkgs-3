From: "tw-360vier" <tw-360vier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linkchecker: 9.3 -> 9.3.1
Date: Mon, 05 Mar 2018 14:59:46 +0000
Message-ID: <36228.rc172213794@nixpkgs.nixlore.dev>
In-Reply-To: <36228.patch.93752a8eebfe@nixpkgs.nixlore.dev>
References: <36228@nixpkgs.nixlore.dev> <36228.patch.93752a8eebfe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36228#discussion_r172213794
X-GitHub-Login: tw-360vier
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

@dotlambda 
should "version" contain the "v" for the tag so it shows up in "${pname}-${version}" or is it allright this way?
