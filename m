From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.stack-data: init at 0.0.7
Date: Thu, 19 Nov 2020 17:43:10 +0000
Message-ID: <88494.rc527077947@nixpkgs.nixlore.dev>
In-Reply-To: <88494.patch.312f23de2902@nixpkgs.nixlore.dev>
References: <88494@nixpkgs.nixlore.dev> <88494.patch.312f23de2902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88494#discussion_r527077947
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/stack-data/default.nix b/pkgs/development/python-modules/stack-data/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +  # let's use fetchgit
> +  src = fetchgit {
> +    url = "https://github.com/alexmojaki/${pname}.git";
> +    rev = "v${version}";
> +    sha256 = "0smifhq8ma8qqhsawmgbfxq5i07rszgysf23i38dlal4h9krm03z";
> +    leaveDotGit = true;
> +  };
> +

```suggestion
  };

  SETUPTOOLS_SCM_PRETEND_VERSION = version;
```
