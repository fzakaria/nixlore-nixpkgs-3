From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Update bpython to 0.17
Date: Sun, 29 Oct 2017 11:29:40 +0000
Message-ID: <30922.rc147578129@nixpkgs.nixlore.dev>
In-Reply-To: <30922.rc147577649@nixpkgs.nixlore.dev>
References: <30922@nixpkgs.nixlore.dev> <30922.rc147577649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30922#discussion_r147578129
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bpython/default.nix b/pkgs/development/python-modules/bpython/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +
> +buildPythonPackage rec {
> +  pname = "bpython";
> +  version = "0.17";
> +  name  = "${pname}-${version}";
> +
> +  # 0.17 is still missing on PyPI, https://github.com/bpython/bpython/issues/706
> +  src = fetchurl {

0.17 is not released to PyPI yet, thats why `fetchUrl` is used. Issue is linked above.
