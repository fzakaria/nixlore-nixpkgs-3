From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.pydruid: init at 0.5.8
Date: Tue, 18 Feb 2020 00:42:14 +0000
Message-ID: <80345.rc380408361@nixpkgs.nixlore.dev>
In-Reply-To: <80345.patch.1e175f1592dc@nixpkgs.nixlore.dev>
References: <80345@nixpkgs.nixlore.dev> <80345.patch.1e175f1592dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80345#discussion_r380408361
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pydruid/default.nix b/pkgs/development/python-modules/pydruid/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "druid-io";
> +    repo = pname;
> +    rev = version;
> +    sha256 = "0zb6zmklib26fzv5dvqzy0h0p1ljjgkklnjm66imc35mx5irpzcv";
> +  };
> +
> +  patchPhase = ''

default patchPhase does a lot of things for you
```suggestion
  postPatch = ''
```
