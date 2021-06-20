From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Setup hook to make Exec= paths absolute in desktop files
Date: Sun, 20 Jun 2021 15:54:47 +0000
Message-ID: <68035.rc654954777@nixpkgs.nixlore.dev>
In-Reply-To: <68035.patch.9c70182a6887@nixpkgs.nixlore.dev>
References: <68035@nixpkgs.nixlore.dev> <68035.patch.9c70182a6887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68035#discussion_r654954777
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -143,6 +143,9 @@ in
>      deps = [ innoextract file-rename ]; }
>      ../build-support/setup-hooks/gog-unpack.sh;
>  
> +  patchDesktopFileExecHook = makeSetupHook {}
> +    ../build-support/setup-hooks/patch-desktop-file-exec.sh;

```suggestion
  patchDesktopFileExecHook = makeSetupHook { } ../build-support/setup-hooks/patch-desktop-file-exec.sh;
```
