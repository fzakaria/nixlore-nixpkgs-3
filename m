From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keeperrl: init at alpha28
Date: Mon, 23 Mar 2020 10:14:45 +0000
Message-ID: <67076.rc396340608@nixpkgs.nixlore.dev>
In-Reply-To: <67076.rc396124421@nixpkgs.nixlore.dev>
References: <67076@nixpkgs.nixlore.dev> <67076.rc396124421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67076#discussion_r396340608
X-GitHub-Login: ghost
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

Is there a style guide reference for this? All references to this attribute in the [manual](https://nixos.org/nixpkgs/manual/) use an unquoted string, and my grepping says that this is how the attribute is set most of the time in the repo.
