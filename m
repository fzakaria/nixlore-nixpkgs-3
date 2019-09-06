From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pygam: init at 0.8.0
Date: Fri, 06 Sep 2019 21:33:33 +0000
Message-ID: <68222.rc321918136@nixpkgs.nixlore.dev>
In-Reply-To: <68222.patch.ad5f497bf552@nixpkgs.nixlore.dev>
References: <68222@nixpkgs.nixlore.dev> <68222.patch.ad5f497bf552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68222#discussion_r321918136
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pygam/default.nix b/pkgs/development/python-modules/pygam/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  };
> +
> +  propagatedBuildInputs = [ future numpy pandas progressbar2 scipy ];
> +  checkInputs = [ pytest ];
> +
> +  meta = with lib; {
> +    description = "A Python implementation of Generalized Additive Models";
> +    homepage = https://github.com/dswah/pyGAM;

un-quoted url's are likely to be phased out, may as well change now
```suggestion
    homepage = "https://github.com/dswah/pyGAM";
```
