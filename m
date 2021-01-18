From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] leap-motion: init at 2.3.1
Date: Mon, 18 Jan 2021 11:42:23 +0000
Message-ID: <70522.rc559507330@nixpkgs.nixlore.dev>
In-Reply-To: <70522.patch.cb33096de1d3@nixpkgs.nixlore.dev>
References: <70522@nixpkgs.nixlore.dev> <70522.patch.cb33096de1d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70522#discussion_r559507330
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/leap-motion/default.nix b/pkgs/misc/leap-motion/default.nix
> @@ -0,0 +1,90 @@
> [...]
> +    homepage = https://www.leapmotion.com/;
> +    description = "Core software for the Leap Motion";
> +    license = stdenv.lib.licenses.unfree;
> +    platforms = stdenv.lib.platforms.linux;
> +    maintainers = [ stdenv.lib.maintainers.noneucat ];
> +  };
> +
> +}

```suggestion
  meta = with lib; {
    homepage = https://www.leapmotion.com/;
    description = "Core software for the Leap Motion";
    license = licenses.unfree;
    platforms = platforms.linux;
    maintainers = [ maintainers.noneucat ];
  };
}
```
