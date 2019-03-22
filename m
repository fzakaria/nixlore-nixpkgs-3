From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] riot-desktop: init at 1.0.4
Date: Fri, 22 Mar 2019 18:26:09 +0000
Message-ID: <57838.rc268290083@nixpkgs.nixlore.dev>
In-Reply-To: <57838.patch.839c988dd0f7@nixpkgs.nixlore.dev>
References: <57838@nixpkgs.nixlore.dev> <57838.patch.839c988dd0f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57838#discussion_r268290083
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/riot/riot-desktop.nix b/pkgs/applications/networking/instant-messengers/riot/riot-desktop.nix
> @@ -0,0 +1,79 @@
> [...]
> +  };
> +
> +  meta = with stdenv.lib; {
> +    description = "A feature-rich client for Matrix.org";
> +    homepage = https://about.riot.im/;
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [ pacien ];
> +    platforms = platforms.all;

I think this should be the same platforms as `electron`.
```suggestion
    inherit (electron.meta) platforms;
```
