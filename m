From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fdroidserver: 2016-05-31 -> 1.1
Date: Tue, 29 Jan 2019 14:44:50 +0000
Message-ID: <54813.rc251861927@nixpkgs.nixlore.dev>
In-Reply-To: <54813.patch.72857e28506f@nixpkgs.nixlore.dev>
References: <54813@nixpkgs.nixlore.dev> <54813.patch.72857e28506f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54813#discussion_r251861927
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/fdroidserver/default.nix b/pkgs/development/tools/fdroidserver/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +, fetchFromGitLab
> +, python3
> +, stdenv }:
> +
> +pythonPackages.buildPythonApplication rec {
> +  version = "1.1";
> +  pname = "fdroidserver";
> +  disabled = ! pythonPackages.isPy3k;

not needed
