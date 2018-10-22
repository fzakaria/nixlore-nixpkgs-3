From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] homely: init at 0.15.3
Date: Mon, 22 Oct 2018 20:58:48 +0000
Message-ID: <48837.rc227136152@nixpkgs.nixlore.dev>
In-Reply-To: <48837.patch.c2acffffea96@nixpkgs.nixlore.dev>
References: <48837@nixpkgs.nixlore.dev> <48837.patch.c2acffffea96@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48837#discussion_r227136152
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/homely/default.nix b/pkgs/applications/misc/homely/default.nix
> @@ -0,0 +1,33 @@
> +{ stdenv
> +  ,pythonPackages
> +}:
> +
> +pythonPackages.buildPythonPackage rec {

```suggestion
pythonPackages.buildPythonApplication rec {
```

This will omit the interpreter version from the pkg, which users don't need to know since it's an application.  See https://nixos.org/nixpkgs/manual/#developing-with-python for detials
