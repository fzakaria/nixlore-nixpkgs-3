From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rpm: 4.14.2.1 -> 4.15.1
Date: Fri, 08 Nov 2019 21:44:23 +0000
Message-ID: <72956.rc344378833@nixpkgs.nixlore.dev>
In-Reply-To: <72956.patch.f56b70378ebc@nixpkgs.nixlore.dev>
References: <72956@nixpkgs.nixlore.dev> <72956.patch.f56b70378ebc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72956#discussion_r344378833
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -4929,7 +4929,7 @@ in {
>  
>    rply = callPackage ../development/python-modules/rply {};
>  
> -  rpm = toPythonModule (pkgs.rpm.override{inherit python;});
> +  rpm = disabledIf (!isPy3k) (toPythonModule (pkgs.rpm.override{ inherit python; }));

The override should be unnecessary now that it will be disabled if python27
```suggestion
  rpm = disabledIf isPy2 (toPythonModule pkgs.rpm);
```
