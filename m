From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quodlibet: skip the python metadata check for the variant pnames
Date: Fri, 01 Jan 2027 02:20:35 +0000
Message-ID: <609177.rc5114211936@nixpkgs.nixlore.dev>
In-Reply-To: <609177.rc5109746319@nixpkgs.nixlore.dev>
References: <609177@nixpkgs.nixlore.dev> <609177.rc5109746319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609177#discussion_r5114211936
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/quodlibet/default.nix b/pkgs/applications/audio/quodlibet/default.nix
> @@ -50,6 +50,9 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
>    version = "4.7.1";
>    pyproject = true;
>  
> +  # the Python distribution is called quodlibet, only the derivation pname carries the variant suffix
> +  dontCheckPythonMetadata = tag != "";

That would disable the check if the pname is set to an incorrect value.
