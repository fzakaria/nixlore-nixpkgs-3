From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pps-tools: init at v1.0.2, enable for chrony, gpsd, ntp
Date: Mon, 02 Jul 2018 22:34:58 +0000
Message-ID: <42889.rc199639747@nixpkgs.nixlore.dev>
In-Reply-To: <42889.patch.764c57a079f7@nixpkgs.nixlore.dev>
References: <42889@nixpkgs.nixlore.dev> <42889.patch.764c57a079f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42889#discussion_r199639747
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -21855,5 +21855,6 @@ with pkgs;
>    yrd = callPackage ../tools/networking/yrd { };
>  
>    powershell = callPackage ../shells/powershell { };
> +  pps-tools = callPackage ../development/libraries/pps-tools { };

This is primarily a set of Linux tools, please move it to `pkgs/os-specific/linux/` and after `powertop` in `all-packages.nix`.
