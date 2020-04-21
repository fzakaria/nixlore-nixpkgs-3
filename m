From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Add Crossfire and Deliantra multiplayer RPG servers
Date: Tue, 21 Apr 2020 16:56:14 +0000
Message-ID: <66415.rc412327071@nixpkgs.nixlore.dev>
In-Reply-To: <66415.patch.c5d61a5e93dc@nixpkgs.nixlore.dev>
References: <66415@nixpkgs.nixlore.dev> <66415.patch.c5d61a5e93dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66415#discussion_r412327071
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/deliantra/deliantra-data.nix b/pkgs/games/deliantra/deliantra-data.nix
> @@ -0,0 +1,16 @@
> [...]
> +  name = "deliantra-data-${version}";
> +  version = "M${deliantra-maps.version}+A${deliantra-arch.version}";
> +
> +  paths = [deliantra-maps deliantra-arch "${deliantra-server}/share/deliantra-server"];
> +
> +  meta = with stdenv.lib; {
> +    description = "Combined game data (maps + archetypes) for the Deliantra free MMORPG";
> +    homepage = http://www.deliantra.net/;

```suggestion
    homepage = "http://www.deliantra.net/";
```
