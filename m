From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linkchecker: 9.3.1 -> 9.4.0
Date: Wed, 24 Jul 2019 06:38:43 +0000
Message-ID: <65294.rc306647864@nixpkgs.nixlore.dev>
In-Reply-To: <65294.patch.a4520359e359@nixpkgs.nixlore.dev>
References: <65294@nixpkgs.nixlore.dev> <65294.patch.a4520359e359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65294#discussion_r306647864
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/linkchecker/default.nix b/pkgs/tools/networking/linkchecker/default.nix
> @@ -1,64 +1,48 @@
> [...]
> -        sha256 = "046q1whg715w2yv33xx6rkj7fspvvz60cl978ax92lnf8j101czx";
> -      };
> -    in [
> -      ./add-no-robots-flag.patch
> -      fix-setup-py
> -    ];
> +  nativeBuildInputs = [ gettext ];
> +  propagatedBuildInputs = with python2Packages; [

```suggestion

  propagatedBuildInputs = with python2Packages; [
```
