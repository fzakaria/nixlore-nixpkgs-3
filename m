From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitAndTools.gh: fix build on darwin
Date: Thu, 19 Mar 2020 04:41:55 +0000
Message-ID: <82916.rc394787410@nixpkgs.nixlore.dev>
In-Reply-To: <82916.rc394772627@nixpkgs.nixlore.dev>
References: <82916@nixpkgs.nixlore.dev> <82916.rc394772627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82916#discussion_r394787410
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/gh/default.nix b/pkgs/applications/version-management/git-and-tools/gh/default.nix
> @@ -20,6 +20,7 @@ buildGoModule rec {
>    subPackages = [ "cmd/gh" ];
>  
>    nativeBuildInputs = [ installShellFiles ];
> +  buildInputs = [ Security ];

yes, fixed. thanks!
