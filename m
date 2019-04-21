From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] chipsec: init at 1.3.7
Date: Sun, 21 Apr 2019 13:14:31 +0000
Message-ID: <52988.rc277167848@nixpkgs.nixlore.dev>
In-Reply-To: <52988.patch.1636f11f12e0@nixpkgs.nixlore.dev>
References: <52988@nixpkgs.nixlore.dev> <52988.patch.1636f11f12e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52988#discussion_r277167848
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -684,6 +684,9 @@ in
>  
>    chezmoi = callPackage ../tools/misc/chezmoi { };
>  
> +  # Without kernel driver, should build and work on non-linux as well

This comment somewhat disagrees with `meta.platforms` which is restricted to x64-linux & macos (which in turn is inconsistent with the package description which also mentions windows). I think its better to remove this comment & just let `meta.platforms` speak by itself.
