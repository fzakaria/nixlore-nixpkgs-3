From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tdm: init at 2.07
Date: Wed, 22 May 2019 04:31:28 +0000
Message-ID: <61764.rc286308904@nixpkgs.nixlore.dev>
In-Reply-To: <61764.patch.affe452edbaa@nixpkgs.nixlore.dev>
References: <61764@nixpkgs.nixlore.dev> <61764.patch.affe452edbaa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61764#discussion_r286308904
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/tdm/default.nix b/pkgs/games/tdm/default.nix
> @@ -0,0 +1,102 @@
> [...]
> +  '';
> +
> +  enableParallelBuilding = true;
> +  sconsFlags = [ "BUILD=release" "TARGET_ARCH=x64" ];
> +  NIX_CFLAGS_COMPILE = ["-Wno-error=format-security"];
> +  meta = with stdenv.lib; {
> +    description = "The Dark Mod - stealth FPS inspired by the Thief series";
> +    homepage = http://www.thedarkmod.com;

```suggestion
    homepage = "http://www.thedarkmod.com";
```
