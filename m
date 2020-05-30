From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] navidrome: init at 0.23.1
Date: Sat, 30 May 2020 17:23:39 +0000
Message-ID: <88928.rc432871830@nixpkgs.nixlore.dev>
In-Reply-To: <88928.patch.70fa933bf14a@nixpkgs.nixlore.dev>
References: <88928@nixpkgs.nixlore.dev> <88928.patch.70fa933bf14a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88928#discussion_r432871830
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/misc/navidrome/default.nix b/pkgs/servers/misc/navidrome/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +     cp navidrome $out/bin
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "Navidrome Music Server and Streamer compatible with Subsonic/Airsonic";
> +    homepage = "https://www.navidrome.org/";
> +    license = stdenv.lib.licenses.gpl3;
> +    platforms = platforms.x86_64;

```suggestion
    platforms = [ "x86_64-linux" ];
```
