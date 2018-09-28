From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.nixpkgs: init at 0.2.2
Date: Fri, 28 Sep 2018 03:44:40 +0000
Message-ID: <47169.rc221134917@nixpkgs.nixlore.dev>
In-Reply-To: <47169.patch.c73048605ca1@nixpkgs.nixlore.dev>
References: <47169@nixpkgs.nixlore.dev> <47169.patch.c73048605ca1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47169#discussion_r221134917
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -8247,6 +8247,21 @@ in {
>      inherit (pkgs) which;
>    };
>  
> +  nixpkgs = if pythonAtLeast "3.5" then null else buildPythonPackage rec {

It's better to set the `disabled` attribute on the derivation than returning `null`.
I think this logic is inverted, currently this package is only available for python2.

I think what you actually want is
`disabled = ! pythonAtLeast "3.5"`.
