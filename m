From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lxd: fix sh not in path
Date: Sun, 03 Feb 2019 17:27:35 +0000
Message-ID: <55073.rc253311172@nixpkgs.nixlore.dev>
In-Reply-To: <55073.patch.6e66402a6f96@nixpkgs.nixlore.dev>
References: <55073@nixpkgs.nixlore.dev> <55073.patch.6e66402a6f96@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55073#discussion_r253311172
X-GitHub-Login: markuskowa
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

Instead of adding `/bin/` to PATH, which is impure you could just add `bash` to the `makeBinPath` list.
