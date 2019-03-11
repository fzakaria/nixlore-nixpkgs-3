From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] turses: fix crash when starting with existing config file
Date: Mon, 11 Mar 2019 22:38:27 +0000
Message-ID: <57461.rc264459153@nixpkgs.nixlore.dev>
In-Reply-To: <57461.patch.6f525a52d0e4@nixpkgs.nixlore.dev>
References: <57461@nixpkgs.nixlore.dev> <57461.patch.6f525a52d0e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57461#discussion_r264459153
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/turses/default.nix b/pkgs/applications/networking/instant-messengers/turses/default.nix
> @@ -27,6 +34,9 @@ buildPythonPackage rec {
>    '';
> 
>    patchPhase = ''
> +    for p in $patches; do
> +        patch -p1 < $p
> +    done

Instead of reimplementing the default `patchPhase`, you can move the  `sed` calls to `postPatch`.
