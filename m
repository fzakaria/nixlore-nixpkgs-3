From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] safety-cli: init at 0.5.1
Date: Thu, 07 May 2020 06:07:44 +0000
Message-ID: <87163.rc421259932@nixpkgs.nixlore.dev>
In-Reply-To: <87163.patch.7b9902a4da68@nixpkgs.nixlore.dev>
References: <87163@nixpkgs.nixlore.dev> <87163.patch.7b9902a4da68@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87163#discussion_r421259932
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -26487,4 +26487,6 @@ in
>    vpsfree-client = callPackage ../tools/virtualization/vpsfree-client {};
>  
>    gpio-utils = callPackage ../os-specific/linux/kernel/gpio-utils.nix { };
> +
> +  safety-cli = with python3.pkgs; toPythonApplication safety;

`all-packages.nix` is in disarry, however, please attempt to place this in a more logical location
