From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keeperrl: init at alpha28
Date: Sun, 22 Mar 2020 18:16:29 +0000
Message-ID: <67076.rc396124421@nixpkgs.nixlore.dev>
In-Reply-To: <67076.patch.7823a68d2a96@nixpkgs.nixlore.dev>
References: <67076@nixpkgs.nixlore.dev> <67076.patch.7823a68d2a96@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67076#discussion_r396124421
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/keeperrl/default.nix b/pkgs/games/keeperrl/default.nix
> @@ -0,0 +1,75 @@
> [...]
> +    cp -r data_free $out/share
> +    cp -r data_contrib $out/share
> +    ${stdenv.lib.optionalString unfree_assets "cp -r data $out/share"}
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "A dungeon management rogue-like";
> +    homepage = https://keeperrl.com/;

```suggestion
    homepage = "https://keeperrl.com/";
```
