From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zk-shell:: init at 1.0.0
Date: Fri, 14 Oct 2016 07:18:47 +0000
Message-ID: <19538.rc83368902@nixpkgs.nixlore.dev>
In-Reply-To: <19538.patch.725544fd9e56@nixpkgs.nixlore.dev>
References: <19538@nixpkgs.nixlore.dev> <19538.patch.725544fd9e56@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19538#discussion_r83368902
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/zk-shell/default.nix b/pkgs/applications/misc/zk-shell/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +    sha256 = "0zisvvlclsf4sdh7dpqcl1149xbxw6pi1aqcwjbqblgf8m4nm0c7";
> +  };
> +
> +  propagatedBuildInputs = (with pythonPackages; [
> +    ansi kazoo nose six tabulate twitter readline
> +  ]);
> +
> +  doCheck = true;

`doCheck` is implicit true for `buildPythonApplication`. 

But the test suite does not work for me, because no `zookeeper` instance is running: https://github.com/rgs1/zk_shell/blob/master/.travis.yml#L10

If you do not find an easy way to fix this, you can skip the test suite as well.
