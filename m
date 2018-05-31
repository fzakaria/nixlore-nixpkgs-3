From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Switch Nixpkgs to using more NetBSD stuff for MUSL
Date: Thu, 31 May 2018 20:53:51 +0000
Message-ID: <41320.rc192234119@nixpkgs.nixlore.dev>
In-Reply-To: <41320.patch.e99322507e45@nixpkgs.nixlore.dev>
References: <41320@nixpkgs.nixlore.dev> <41320.patch.e99322507e45@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41320#discussion_r192234119
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -21462,6 +21457,10 @@ with pkgs;
>                        mount wall hostname more sysctl getconf
>                        getent;
>  
> +  fts = if hostPlatform.isMusl then netbsd.fts else null;

Maybe there is some `meta.available` thing you can do instead of `null`?
