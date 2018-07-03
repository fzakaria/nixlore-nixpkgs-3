From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pscircle: init at v1.0.0
Date: Tue, 03 Jul 2018 13:24:44 +0000
Message-ID: <42870.rc199805102@nixpkgs.nixlore.dev>
In-Reply-To: <42870.patch.60d0e80786e5@nixpkgs.nixlore.dev>
References: <42870@nixpkgs.nixlore.dev> <42870.patch.60d0e80786e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42870#discussion_r199805102
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/pscircle/default.nix b/pkgs/os-specific/linux/pscircle/default.nix
> @@ -1,13 +1,14 @@
> [...]
>    version = "1.0.0";
>  
> -  src = fetchGit {
> -    url = "https://gitlab.com/mildlyparallel/pscircle.git";
> +  src = fetchFromGitLab {
> +    owner = "mildlyparallel";
> +    repo = "pscircle";
>      rev = "3ddc37dd859472a28e2d12b518201db7793f004a";

please use `rev = "v${version}";` because this will make it easier to update the package
