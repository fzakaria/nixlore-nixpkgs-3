From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] (jira-cli) init at 2.2
Date: Wed, 25 Apr 2018 05:31:58 +0000
Message-ID: <30833.rc183945473@nixpkgs.nixlore.dev>
In-Reply-To: <30833.patch.51f4a46af29c@nixpkgs.nixlore.dev>
References: <30833@nixpkgs.nixlore.dev> <30833.patch.51f4a46af29c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30833#discussion_r183945473
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -6880,6 +6920,34 @@ in {
>  
>    jinja2_pluralize = callPackage ../development/python-modules/jinja2_pluralize { };
>  
> +  jira = buildPythonPackage rec {
> +    name = "${pname}-${version}";

The `name` attribute is added by `buildPython*` and should therefore be removed.
