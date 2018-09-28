From: "t184256" <t184256@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.nixpkgs: init at 0.2.2
Date: Fri, 28 Sep 2018 03:52:42 +0000
Message-ID: <47169.rc221135652@nixpkgs.nixlore.dev>
In-Reply-To: <47169.rc221134917@nixpkgs.nixlore.dev>
References: <47169@nixpkgs.nixlore.dev> <47169.rc221134917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47169#discussion_r221135652
X-GitHub-Login: t184256
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -8247,6 +8247,21 @@ in {
>      inherit (pkgs) which;
>    };
>  
> +  nixpkgs = if pythonAtLeast "3.5" then null else buildPythonPackage rec {

Changed to `disabled = ! pythonAtLeast "3.5"`
