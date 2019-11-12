From: "cko" <cko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitAndTools.git-extras: 4.7.0 -> 5.0.0
Date: Tue, 12 Nov 2019 17:30:30 +0000
Message-ID: <70210.rc345343594@nixpkgs.nixlore.dev>
In-Reply-To: <70210.rc344486569@nixpkgs.nixlore.dev>
References: <70210@nixpkgs.nixlore.dev> <70210.rc344486569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70210#discussion_r345343594
X-GitHub-Login: cko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/git-extras/default.nix b/pkgs/applications/version-management/git-and-tools/git-extras/default.nix
> @@ -1,16 +1,22 @@
> [...]
> +
>    dontBuild = true;
>  
> +  preInstall = ''
> +    patchShebangs .
> +  '';
> +
>    installFlags = [ "DESTDIR=${placeholder "out"}" "PREFIX=" ];

fixed
