From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tigervnc: correct default ssh client path
Date: Fri, 08 Sep 2017 18:18:51 +0000
Message-ID: <29084.rc137857007@nixpkgs.nixlore.dev>
In-Reply-To: <29084.patch.ad1e6351e874@nixpkgs.nixlore.dev>
References: <29084@nixpkgs.nixlore.dev> <29084.patch.ad1e6351e874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29084#discussion_r137857007
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/tigervnc/default.nix b/pkgs/tools/admin/tigervnc/default.nix
> @@ -91,6 +91,11 @@ stdenv.mkDerivation rec {
>  
>    enableParallelBuilding = true;
>  
> +  postPatch = ''

The [`patchPhase`](https://github.com/jasom/nixpkgs/blob/65e228007de0dd09463c4f9d0231d40744555c8d/pkgs/tools/admin/tigervnc/default.nix#L25) is overridden, so the post hook won't get executed.
