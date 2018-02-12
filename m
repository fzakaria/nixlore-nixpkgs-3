From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] catfish: 1.4.2 -> 1.4.4
Date: Mon, 12 Feb 2018 17:59:24 +0000
Message-ID: <34899.rc167636800@nixpkgs.nixlore.dev>
In-Reply-To: <34899.patch.23e0d7de52f5@nixpkgs.nixlore.dev>
References: <34899@nixpkgs.nixlore.dev> <34899.patch.23e0d7de52f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34899#discussion_r167636800
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/search/catfish/default.nix b/pkgs/applications/search/catfish/default.nix
> @@ -45,6 +45,9 @@ pythonPackages.buildPythonApplication rec {
>      done
>    '';
>  
> +  # Disable tests, they don't exist and break the builds (according to debian)
> +  doCheck = false;

Better check yourself. Are there tests or are there no tests?
