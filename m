From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Add Crossfire and Deliantra multiplayer RPG servers
Date: Tue, 21 Apr 2020 16:59:39 +0000
Message-ID: <66415.rc412329774@nixpkgs.nixlore.dev>
In-Reply-To: <66415.patch.2e4e939240c2@nixpkgs.nixlore.dev>
References: <66415@nixpkgs.nixlore.dev> <66415.patch.2e4e939240c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66415#discussion_r412329774
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/crossfire/crossfire-client.nix b/pkgs/games/crossfire/crossfire-client.nix
> @@ -0,0 +1,25 @@
> [...]
> +  src = fetchsvn {
> +    url = "http://svn.code.sf.net/p/crossfire/code/client/trunk/";
> +    sha256 = sha256;
> +    rev = rev;
> +  };
> +
> +  nativeBuildInputs = with pkgs; [cmake pkg-config perl vala];
> +  buildInputs = with pkgs; [gtk2 pcre zlib libpng fribidi harfbuzzFull xorg.libpthreadstubs

```suggestion
  buildInputs = [gtk2 pcre zlib libpng fribidi harfbuzzFull xorg.libpthreadstubs
```
