From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pythonPackages.{aadict,,globre,pxml}: init at 0.2.3, 0.1.5, 0.2.13 respectively
Date: Wed, 17 Jun 2020 19:09:27 +0000
Message-ID: <84973.rc441773199@nixpkgs.nixlore.dev>
In-Reply-To: <84973.patch.e1024031bb3d@nixpkgs.nixlore.dev>
References: <84973@nixpkgs.nixlore.dev> <84973.patch.e1024031bb3d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84973#discussion_r441773199
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pxml/default.nix b/pkgs/development/python-modules/pxml/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +    sha256 = "0c9zzfv6ciyf9qm7556wil45xxgykg1cj8isp1b88gimwcb2hxg4";
> +  };
> +
> +  propagatedBuildInputs = [ blessings six ];
> +  checkInputs = [ nose coverage ];
> +
> +  checkPhase = ''
> +    nosetests -e 'test_prefixedWhitespace'

can you add a comment why this test is excluded?
