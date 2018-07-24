From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ipgrep: init at 1.0
Date: Tue, 24 Jul 2018 21:29:06 +0000
Message-ID: <43887.rc204917643@nixpkgs.nixlore.dev>
In-Reply-To: <43887.patch.8a7b3f48c427@nixpkgs.nixlore.dev>
References: <43887@nixpkgs.nixlore.dev> <43887.patch.8a7b3f48c427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43887#discussion_r204917643
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/ipgrep/default.nix b/pkgs/tools/networking/ipgrep/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +pythonPackages.buildPythonApplication rec {
> +  version = "1.0";
> +  pname = "ipgrep";
> +
> +  src = fetchFromGitHub {
> +    owner = "jedisct1";
> +    repo = pname;
> +    rev = "${version}";

`rev = version;`
