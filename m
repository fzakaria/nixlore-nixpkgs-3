From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitAndTools.gitFastExport: (old) -> v190107
Date: Sat, 11 May 2019 07:12:48 +0000
Message-ID: <60653.rc283085509@nixpkgs.nixlore.dev>
In-Reply-To: <60653.patch.1d13eb119d68@nixpkgs.nixlore.dev>
References: <60653@nixpkgs.nixlore.dev> <60653.patch.1d13eb119d68@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60653#discussion_r283085509
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/fast-export/default.nix b/pkgs/applications/version-management/git-and-tools/fast-export/default.nix
> @@ -1,41 +1,42 @@
> [...]
> +  pname = "fast-export";
> +  version = "v190107";
>  
>    src = fetchgit {
>      url = git://repo.or.cz/fast-export.git;
> -    rev = "d202200fd9daa75cdb37d4cf067d4ca00e269535";
> -    sha256 = "0m4llsg9rx4sza1kf39kxsdvhi6y87a18wm5k19c5r2h3vpylwcc";
> +    rev = "${version}";

```suggestion
    rev = "v${version}";
```
