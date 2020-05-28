From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.hiyapyco: init at 0.4.16
Date: Thu, 28 May 2020 22:18:19 +0000
Message-ID: <88871.rc432155391@nixpkgs.nixlore.dev>
In-Reply-To: <88871.patch.9d4772b67211@nixpkgs.nixlore.dev>
References: <88871@nixpkgs.nixlore.dev> <88871.patch.9d4772b67211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88871#discussion_r432155391
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hiyapyco/default.nix b/pkgs/development/python-modules/hiyapyco/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  };
> +
> +  propagatedBuildInputs = [ pyyaml jinja2 ];
> +
> +  checkPhase = ''
> +    set -e
> +    find test -name 'test_*.py' -exec python {} \;
> +  '';

... wish they used a standard test runner like pytest... but i guess this does run tests
