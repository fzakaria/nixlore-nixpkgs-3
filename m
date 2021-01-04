From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] resholve: init at 0.4.0
Date: Mon, 04 Jan 2021 06:12:01 +0000
Message-ID: <85827.rc551132807@nixpkgs.nixlore.dev>
In-Reply-To: <85827.rc551080470@nixpkgs.nixlore.dev>
References: <85827@nixpkgs.nixlore.dev> <85827.rc551080470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85827#discussion_r551132807
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/misc/resholve/default.nix b/pkgs/development/misc/resholve/default.nix
> @@ -0,0 +1,13 @@
> +{ callPackage
> +, doCheck ? true
> +}:
> +let
> +  resholve = callPackage ./resholve.nix { inherit doCheck; };
> +  resholvePackage =
> +    callPackage ./resholve-package.nix { inherit resholve; };

Not keen to add extra friction to developing this out-of-tree in the resholve repo and porting fixes/changes/improvements (this closely tracks resholve's CLI API). 

I did go ahead and flatten the namespace out in https://github.com/NixOS/nixpkgs/pull/85827/commits/e9868c1ac77b9420b822a3df354023ffc3c47b7b, which I hope achieves most of your goal here.
