From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fetchgit: add tag argument
Date: Sat, 17 Nov 2018 13:14:22 +0000
Message-ID: <50492.rc234408188@nixpkgs.nixlore.dev>
In-Reply-To: <50492.patch.312b2e14a7f2@nixpkgs.nixlore.dev>
References: <50492@nixpkgs.nixlore.dev> <50492.patch.312b2e14a7f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50492#discussion_r234408188
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchgit/default.nix b/pkgs/build-support/fetchgit/default.nix
> @@ -45,11 +45,17 @@ in
>  
>  assert deepClone -> leaveDotGit;
>  
> -if md5 != "" then
> +if rev != null && tag != null then
> +  throw "fetchgit cannot take both tag and name arguments"

`name` is also mutually exclusive with `tag` and `rev` right?
