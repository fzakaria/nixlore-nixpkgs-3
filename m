From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.trueskill: init at 0.4.5
Date: Mon, 29 Oct 2018 22:33:21 +0000
Message-ID: <49342.rc229122378@nixpkgs.nixlore.dev>
In-Reply-To: <49342.rc228887313@nixpkgs.nixlore.dev>
References: <49342@nixpkgs.nixlore.dev> <49342.rc228887313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49342#discussion_r229122378
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/trueskill/default.nix b/pkgs/development/python-modules/trueskill/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  version = "0.4.5";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "1fv7g1szyjykja9mzax2w4js7jm2z7wwzgnr5dqrsdi84j6v8qlx";
> +  };
> +
> +  buildInputs = [

It seems like it is a runtime dep: https://github.com/sublee/trueskill/blob/fdd12322d35db295349f20840de262faa28bc76a/trueskill/__init__.py#L17
