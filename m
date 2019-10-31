From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pidgin-opensteamworks: git-2018-08-02 -> 1.7
Date: Thu, 31 Oct 2019 11:00:03 +0000
Message-ID: <72295.rc341074347@nixpkgs.nixlore.dev>
In-Reply-To: <72295.patch.076848fc12f5@nixpkgs.nixlore.dev>
References: <72295@nixpkgs.nixlore.dev> <72295.patch.076848fc12f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72295#discussion_r341074347
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/pidgin-plugins/pidgin-opensteamworks/default.nix b/pkgs/applications/networking/instant-messengers/pidgin-plugins/pidgin-opensteamworks/default.nix
> @@ -1,23 +1,33 @@
> [...]
> -    sha256 = "0qyxfrfzsm43f1gmbg350znwxld1fqr9a9yziqs322bx2vglzgfh";
> +    rev = version;
> +    sha256 = "0zxd45g9ycw5kmm4i0800jnqg1ms2gbqcld6gkyv6n3ac1wxizpj";
>    };
>  
> -  preConfigure = "cd steam-mobile";
> +  preConfigure = ''
> +    cd steam-mobile

You can replace the preConfigure hook with  `sourceRoot = "source/steam-mobile";`
