From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libslirp: init at 4.2.0
Date: Thu, 19 Mar 2020 06:57:18 +0000
Message-ID: <82905.rc394822437@nixpkgs.nixlore.dev>
In-Reply-To: <82905.patch.441c435fc325@nixpkgs.nixlore.dev>
References: <82905@nixpkgs.nixlore.dev> <82905.patch.441c435fc325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82905#discussion_r394822437
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -4910,6 +4910,8 @@ in
>  
>    librest = callPackage ../development/libraries/librest { };
>  
> +  libslirp = callPackage ../tools/networking/libslirp { };

This is not a tool (it provides no binaries): please move its files to ../development/libraries (and its definition near libsigsegv).
