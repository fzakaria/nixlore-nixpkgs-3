From: "megheaiulian" <megheaiulian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lxd: fix sh not in path
Date: Mon, 04 Feb 2019 07:50:50 +0000
Message-ID: <55073.rc253369197@nixpkgs.nixlore.dev>
In-Reply-To: <55073.rc253311172@nixpkgs.nixlore.dev>
References: <55073@nixpkgs.nixlore.dev> <55073.rc253311172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55073#discussion_r253369197
X-GitHub-Login: megheaiulian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/lxd/default.nix b/pkgs/tools/admin/lxd/default.nix
> @@ -30,7 +30,7 @@ buildGoPackage rec {
>      # binaries from test/
>      rm $bin/bin/{deps,macaroon-identity}
>  
> -    wrapProgram $bin/bin/lxd --prefix PATH ":" ${stdenv.lib.makeBinPath [
> +    wrapProgram $bin/bin/lxd --prefix PATH : /bin/:${stdenv.lib.makeBinPath [

@markus1189 Thanks for the info. I didn't knew what package had `sh` executable. Updated the PR.
