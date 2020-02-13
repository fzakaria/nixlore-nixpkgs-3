From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fetchgit: add SRI hash support
Date: Thu, 13 Feb 2020 09:22:03 +0000
Message-ID: <79987.rc378737970@nixpkgs.nixlore.dev>
In-Reply-To: <79987.rc378735698@nixpkgs.nixlore.dev>
References: <79987@nixpkgs.nixlore.dev> <79987.rc378735698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79987#discussion_r378737970
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchgit/default.nix b/pkgs/build-support/fetchgit/default.nix
> @@ -12,7 +12,22 @@
> [...]
>    in "${if matched == null then base else builtins.head matched}${appendShort}";
>  in
> -{ url, rev ? "HEAD", md5 ? "", sha256 ? "", leaveDotGit ? deepClone
> +{ url
> +, rev ? "HEAD"
> +
> +, # SRI hash.
> +  hash ? ""

Should I rename it in https://github.com/NixOS/nixpkgs/commit/267c8d6b2fea05bc811c8e2c2f4529b1436eeb9a as well?
