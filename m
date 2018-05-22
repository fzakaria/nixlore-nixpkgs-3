From: "zx2c4" <zx2c4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireguard-tools: clean up, wrap w/ wireguard-go on Darwin
Date: Tue, 22 May 2018 01:23:31 +0000
Message-ID: <40907.rc189755291@nixpkgs.nixlore.dev>
In-Reply-To: <40907.patch.e9e044abbb96@nixpkgs.nixlore.dev>
References: <40907@nixpkgs.nixlore.dev> <40907.patch.e9e044abbb96@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40907#discussion_r189755291
X-GitHub-Login: zx2c4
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

Why was this line removed from wireguard-tools.nix but kept in wireguard.nix?
