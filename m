From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] add pdfrw and pagelabels
Date: Fri, 11 Oct 2019 17:44:37 +0000
Message-ID: <69637.rc334103202@nixpkgs.nixlore.dev>
In-Reply-To: <69637.rc334018957@nixpkgs.nixlore.dev>
References: <69637@nixpkgs.nixlore.dev> <69637.rc334018957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69637#discussion_r334103202
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pdfrw/default.nix b/pkgs/development/python-modules/pdfrw/default.nix
> @@ -0,0 +1,20 @@
> [...]
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "1x1yp63lg3jxpg9igw8lh5rc51q353ifsa1bailb4qb51r54kh0d";
> +  };
> +
> +  # no python3 support yet
> +  doCheck = false;

there should be an attempt to run all the pure tests that you can. There will be some that you can't do in a sandbox environment, but we want to guarentee that the package wont break when your dependencies get bumped.
