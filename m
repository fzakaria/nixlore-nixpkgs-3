From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] catfish: 1.4.2 -> 1.4.4
Date: Mon, 12 Feb 2018 19:49:44 +0000
Message-ID: <34899.rc167666921@nixpkgs.nixlore.dev>
In-Reply-To: <34899.rc167636800@nixpkgs.nixlore.dev>
References: <34899@nixpkgs.nixlore.dev> <34899.rc167636800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34899#discussion_r167666921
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

Looking at the tarball, I don't see any test. Do you know what command needs to be run for the tests? If not, I think you can honestly say there are no tests. Please leave a comment why you disable them in this case.
