From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pam: init at 1.8.4
Date: Tue, 07 Apr 2020 03:23:57 +0000
Message-ID: <84544.rc404513177@nixpkgs.nixlore.dev>
In-Reply-To: <84544.patch.d60191172216@nixpkgs.nixlore.dev>
References: <84544@nixpkgs.nixlore.dev> <84544.patch.d60191172216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84544#discussion_r404513177
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pam/default.nix b/pkgs/development/python-modules/pam/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +  postPatch = ''
> +    sed "s|find_library(\"pam\")|\"${pam}/lib/libpam.so\"|g" -i pam.py
> +  '';
> +
> +  meta = {
> +    description = "Python pam module supporting py3 (and py2)";
> +    homepage = https://github.com/FirefighterBlu3/python-pam;

```suggestion
    homepage = "https://github.com/FirefighterBlu3/python-pam";
```
