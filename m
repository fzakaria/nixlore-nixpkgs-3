From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireguard-tools: clean up, wrap w/ wireguard-go on Darwin
Date: Tue, 22 May 2018 01:26:10 +0000
Message-ID: <40907.rc189755601@nixpkgs.nixlore.dev>
In-Reply-To: <40907.rc189755291@nixpkgs.nixlore.dev>
References: <40907@nixpkgs.nixlore.dev> <40907.rc189755291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40907#discussion_r189755601
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/wireguard-tools/default.nix b/pkgs/tools/networking/wireguard-tools/default.nix
> @@ -1,46 +1,43 @@
> [...]
> +    for f in $out/bin/*; do
> +      wrapProgram $f --prefix PATH : ${wireguard-go}/bin
> +    done
>    '';
>  
>    meta = with stdenv.lib; {
> -    homepage     = https://www.wireguard.com/;
> -    downloadPage = https://git.zx2c4.com/WireGuard/refs/;

Didn't mean to remove. You noticed faster than I could amend :-)
