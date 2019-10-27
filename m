From: "mmahut" <mmahut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] keeperrl: init at 2019-10-21
Date: Sun, 27 Oct 2019 12:09:42 +0000
Message-ID: <72051.rc339339253@nixpkgs.nixlore.dev>
In-Reply-To: <72051.patch.df339586450c@nixpkgs.nixlore.dev>
References: <72051@nixpkgs.nixlore.dev> <72051.patch.df339586450c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72051#discussion_r339339253
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/keeperrl/default.nix b/pkgs/games/keeperrl/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +    mkdir -p $out/share/keeperrl $out/bin $out/share/applications
> +    cp ./keeper $out/bin/
> +    cp -r ./appconfig.txt data_contrib data_free $out/share/keeperrl
> +    cp ${desktopItem}/share/applications/*.desktop $out/share/applications
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    homepage = http://keeperrl.com/;

```suggestion
    homepage = "http://keeperrl.com/";
```
