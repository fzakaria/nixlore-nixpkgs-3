From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages.lpeg: 1.0.1 -> 1.0.2
Date: Wed, 05 Jun 2019 07:35:09 +0000
Message-ID: <62716.rc290611747@nixpkgs.nixlore.dev>
In-Reply-To: <62716.patch.cbce3012b20c@nixpkgs.nixlore.dev>
References: <62716@nixpkgs.nixlore.dev> <62716.patch.cbce3012b20c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62716#discussion_r290611747
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lua-modules/generated-packages.nix b/pkgs/development/lua-modules/generated-packages.nix
> @@ -239,6 +239,25 @@ lgi = buildLuarocksPackage {
> [...]
> +    url    = https://luarocks.org/lpeg-1.0.2-1.src.rock;
> +    sha256 = "1g5zmfh0x7drc6mg2n0vvlga2hdc08cyp3hnb22mh1kzi63xdl70";
> +  };
> +  disabled = (luaOlder "5.1");
> +  propagatedBuildInputs = [ lua ];
> +
> +  meta = {
> +    homepage = "http://www.inf.puc-rio.br/~roberto/lpeg.html";

The correct homepage is our previous one without `.html`, this one redirects to a 404 page. A minor annoyance that we're inheriting this wrong homepage link from the luarocks package now, if you ask me.

Dunno where you'd have to report that to get it fixed, I don't see anything helpful on the webpage.
https://luarocks.org/modules/gvvaughan/lpeg
