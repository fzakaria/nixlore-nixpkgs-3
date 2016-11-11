From: "mguentner" <mguentner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] subsurface init at 4.5.6 and dependencies (libdivecomputer, libmarble-ssrf, libgit2 @ 0.23.2)
Date: Fri, 11 Nov 2016 14:21:26 +0000
Message-ID: <20311.rc87594472@nixpkgs.nixlore.dev>
In-Reply-To: <20311.rc87488134@nixpkgs.nixlore.dev>
References: <20311@nixpkgs.nixlore.dev> <20311.rc87488134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20311#discussion_r87594472
X-GitHub-Login: mguentner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -3716,6 +3720,12 @@ in
>  
>    sstp = callPackage ../tools/networking/sstp {};
>  
> +  subsurface =
> +    let callpkg = qt55.callPackage;

`qt55.callPackage` is needed to resolve `qtbase`, `qttools`, etc. in `pkgs/applications/misc/subsurface/default.nix` - without that, `qt` packages are not defined properly. Please correct me if I am wrong.
