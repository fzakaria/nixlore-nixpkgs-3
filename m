From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fusee-interface-tk: init at 1.0.0
Date: Sun, 02 Feb 2020 10:31:31 +0000
Message-ID: <79082.rc373835143@nixpkgs.nixlore.dev>
In-Reply-To: <79082.patch.cec9f6e5712d@nixpkgs.nixlore.dev>
References: <79082@nixpkgs.nixlore.dev> <79082.patch.cec9f6e5712d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79082#discussion_r373835143
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -3451,6 +3451,8 @@ in
>    fuse-7z-ng = callPackage ../tools/filesystems/fuse-7z-ng { };
>  
>    fuse-overlayfs = callPackage ../tools/filesystems/fuse-overlayfs {};
> +  
> +  fusee-interface-tk = callPackage ../applications/misc/fusee-interface-tk { };

Consider using:
```suggestion
  fusee-interface-tk = python3Packages.callPackage ../applications/misc/fusee-interface-tk { };
```
