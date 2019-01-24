From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dvc: init at 0.24.3
Date: Thu, 24 Jan 2019 15:26:49 +0000
Message-ID: <54530.rc250651017@nixpkgs.nixlore.dev>
In-Reply-To: <54530.rc250649961@nixpkgs.nixlore.dev>
References: <54530@nixpkgs.nixlore.dev> <54530.rc250649961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54530#discussion_r250651017
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -1345,6 +1345,15 @@ in
>  
>    duperemove = callPackage ../tools/filesystems/duperemove { };
>  
> +  dvc = callPackage ../applications/version-management/dvc { };

Nope, we don't want to do this because we might have to override a Python package some day.
