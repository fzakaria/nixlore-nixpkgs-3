From: "nyarly" <nyarly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] (jira-cli) init at 2.2
Date: Mon, 23 Apr 2018 18:47:22 +0000
Message-ID: <30833.rc183499733@nixpkgs.nixlore.dev>
In-Reply-To: <30833.rc183282189@nixpkgs.nixlore.dev>
References: <30833@nixpkgs.nixlore.dev> <30833.rc183282189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30833#discussion_r183499733
X-GitHub-Login: nyarly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -5097,6 +5097,26 @@ in {
>      };
>    };
>  
> +  keyrings = {
> +    alt = buildPythonPackage rec {
> +      name = "keyrings.alt-${version}";
> +      version = "2.3";
> +      src = pkgs.fetchurl {

The fetchurl from the mirror was in imitation of other expressions here. I'll happily change mine, but can I suggest that should be done across the python-packages modules?
