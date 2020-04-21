From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Add Crossfire and Deliantra multiplayer RPG servers
Date: Tue, 21 Apr 2020 16:55:20 +0000
Message-ID: <66415.rc412326300@nixpkgs.nixlore.dev>
In-Reply-To: <66415.patch.2e4e939240c2@nixpkgs.nixlore.dev>
References: <66415@nixpkgs.nixlore.dev> <66415.patch.2e4e939240c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66415#discussion_r412326300
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/crossfire/crossfire-client.nix b/pkgs/games/crossfire/crossfire-client.nix
> @@ -0,0 +1,25 @@
> [...]
> +  nativeBuildInputs = with pkgs; [cmake pkg-config perl vala];
> +  buildInputs = with pkgs; [gtk2 pcre zlib libpng fribidi harfbuzzFull xorg.libpthreadstubs
> +    xorg.libXdmcp utillinuxMinimal curl SDL SDL_image SDL_mixer libselinux libsepol];
> +  hardeningDisable = [ "format" ];
> +
> +  meta = with stdenv.lib; {
> +    description = "GTKv2 client for the Crossfire free MMORPG";
> +    homepage = http://crossfire.real-time.com/;

```suggestion
    homepage = "http://crossfire.real-time.com/";
```
