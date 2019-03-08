From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Typed `nixpkgs.config` with Gentoo-like use-flags
Date: Fri, 08 Mar 2019 11:10:16 +0000
Message-ID: <56227.rc263743145@nixpkgs.nixlore.dev>
In-Reply-To: <56227.rc263729505@nixpkgs.nixlore.dev>
References: <56227@nixpkgs.nixlore.dev> <56227.rc263729505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56227#discussion_r263743145
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/default.nix b/pkgs/top-level/default.nix
> @@ -23,7 +23,7 @@
>    localSystem
>  
>  , # The system packages will ultimately be run on.
> -  crossSystem ? localSystem
> +  crossSystem

I'm fine with exporting `localSystem` and `crossSystem` to `config`, but overriding those in `config`... Not sure it is worth it. If smbd will ever want to `config.localSystem != config.crossSystem` we can instead export `isCrossBuild` for this usecase.
