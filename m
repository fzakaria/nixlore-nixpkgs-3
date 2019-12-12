From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teams: init at 1.2.00.32451
Date: Thu, 12 Dec 2019 13:19:16 +0000
Message-ID: <75505.rc357139536@nixpkgs.nixlore.dev>
In-Reply-To: <75505.patch.8dbf931593a3@nixpkgs.nixlore.dev>
References: <75505@nixpkgs.nixlore.dev> <75505.patch.8dbf931593a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75505#discussion_r357139536
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/teams/default.nix b/pkgs/applications/networking/instant-messengers/teams/default.nix
> @@ -0,0 +1,124 @@
> [...]
> +    sha256 = "1p053kg5qksr78v2h7cxia5mb9kzgfwm6n99x579vfx48kka1n18";
> +  };
> +
> +  nativeBuildInputs = [ dpkg autoPatchelfHook wrapGAppsHook ];
> +
> +  unpackCmd = "dpkg -x $curSrc .";
> +
> +  buildInputs = [

can we just reuse `atomEnv.packages`? We probably need to move that into a better attribute.
