From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitAndTools.git-workspace: init at 0.4.1
Date: Thu, 30 Jan 2020 02:06:02 +0000
Message-ID: <77082.rc372727827@nixpkgs.nixlore.dev>
In-Reply-To: <77082.rc372697236@nixpkgs.nixlore.dev>
References: <77082@nixpkgs.nixlore.dev> <77082.rc372697236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77082#discussion_r372727827
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/git-workspace/default.nix b/pkgs/applications/version-management/git-and-tools/git-workspace/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +  meta = with stdenv.lib; {
> +    description = "Sync personal and work git repositories from multiple providers";
> +    homepage = src.meta.homepage;
> +    license = with licenses; [ mit ];
> +    platforms = platforms.all;
> +    maintainers = with maintainers; [ misuzu ];
> +  };
> +}

Unfortunately there isn't. And I think nixfmt is more for formatting nix code and not nixpkgs, and in growing popularity https://github.com/nix-community/nixpkgs-fmt. But I can ask many many of the core body that expressions without whitespace separating attributes is pretty ugly.

I'm not sure if the coding conventions mentions this https://nixos.org/nixpkgs/manual/#chap-conventions, but a cursory look at nixpkgs hopefully reveals this (recent expressions).
