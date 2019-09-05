From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wtf: Add `infocmp` to PATH, fixes #68103
Date: Thu, 05 Sep 2019 17:00:14 +0000
Message-ID: <68134.rc321376548@nixpkgs.nixlore.dev>
In-Reply-To: <68134.rc321328107@nixpkgs.nixlore.dev>
References: <68134@nixpkgs.nixlore.dev> <68134.rc321328107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68134#discussion_r321376548
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/wtf/default.nix b/pkgs/applications/misc/wtf/default.nix
> @@ -27,6 +31,10 @@ buildGoModule rec {
>      runHook postBuild
>    '';
>  
> +  postInstall = ''
> +    wrapProgram "$out/bin/wtf" --prefix PATH : "${ncurses.dev}/bin"

LGTM. makeBinPath is only helpful when you are adding many packages to the PATH.
