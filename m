From: "hlolli" <hlolli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graalvm: rc8->rc15
Date: Sun, 14 Apr 2019 19:30:22 +0000
Message-ID: <59371.rc275170590@nixpkgs.nixlore.dev>
In-Reply-To: <59371.patch.93795a96104a@nixpkgs.nixlore.dev>
References: <59371@nixpkgs.nixlore.dev> <59371.patch.93795a96104a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59371#discussion_r275170590
X-GitHub-Login: hlolli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/graalvm/default.nix b/pkgs/development/compilers/graalvm/default.nix
> @@ -1,31 +1,86 @@
> [...]
> +  truffleMake = ./truffle.make;
> +  makeMxGitCache = list: out: ''
> +     mkdir ${out}
> +    ${lib.concatMapStrings ({ url, name, rev, sha256 }: ''
> +      mkdir -p ${out}/${name}
> +      cp -rf ${fetchgit { preferLocalBuild = false;
> +                          deepClone = true;
> +                          leaveDotGit = true;

Fixed
