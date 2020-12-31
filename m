From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] resholve: init at 0.4.0
Date: Thu, 31 Dec 2020 15:50:11 +0000
Message-ID: <85827.rc550508924@nixpkgs.nixlore.dev>
In-Reply-To: <85827.patch.acdd2ce33ae9@nixpkgs.nixlore.dev>
References: <85827@nixpkgs.nixlore.dev> <85827.patch.acdd2ce33ae9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85827#discussion_r550508924
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/misc/resholve/resholve.nix b/pkgs/development/misc/resholve/resholve.nix
> @@ -0,0 +1,79 @@
> [...]
> +    description = "Resolve external shell-script dependencies";
> +    homepage = "https://github.com/abathur/resholve";
> +    license = with stdenv.lib.licenses; [
> +      mit
> +    ];
> +    maintainers = with stdenv.lib.maintainers; [ abathur ];
> +    platforms = stdenv.lib.platforms.all;
> +  };

```suggestion
  meta = with stdenv.lib; {
    description = "Resolve external shell-script dependencies";
    homepage = "https://github.com/abathur/resholve";
    license = with licenses; [ mit ];
    maintainers = with maintainers; [ abathur ];
    platforms = platforms.all;
  };
```
