From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kitty: fix locating libstartup-notification-1
Date: Sat, 20 Oct 2018 16:15:02 +0000
Message-ID: <48747.rc226831903@nixpkgs.nixlore.dev>
In-Reply-To: <48747.patch.2fdfa2115df5@nixpkgs.nixlore.dev>
References: <48747@nixpkgs.nixlore.dev> <48747.patch.2fdfa2115df5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48747#discussion_r226831903
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/kitty/default.nix b/pkgs/applications/misc/kitty/default.nix
> @@ -29,8 +29,8 @@ buildPythonApplication rec {
>    outputs = [ "out" "terminfo" ];
>  
>    postPatch = ''
> -    substituteInPlace kitty/utils.py \

Could you move this into a patch file using `substituteAll`? Then issue like this will not happen in the future.
