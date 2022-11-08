From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] rutorrent: init at 3.10-beta
Date: Tue, 08 Nov 2022 00:22:33 +0000
Message-ID: <85613.rc1016025095@nixpkgs.nixlore.dev>
In-Reply-To: <85613.patch.862a4c1593df@nixpkgs.nixlore.dev>
References: <85613@nixpkgs.nixlore.dev> <85613.patch.862a4c1593df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85613#discussion_r1016025095
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/p2p/rutorrent/default.nix b/pkgs/applications/networking/p2p/rutorrent/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  };
> +
> +  installPhase = ''
> +    mkdir -p $out/
> +    cp -r . $out/
> +  '';
> +
> +  meta = with stdenv.lib; {

```suggestion
  meta = with lib; {
```
