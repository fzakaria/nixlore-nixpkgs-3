From: "ndowens" <ndowens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vogl: init at 2016-05-13
Date: Sat, 18 Mar 2017 22:32:54 +0000
Message-ID: <24002.rc106792956@nixpkgs.nixlore.dev>
In-Reply-To: <24002.patch.03ddb417c3f6@nixpkgs.nixlore.dev>
References: <24002@nixpkgs.nixlore.dev> <24002.patch.03ddb417c3f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24002#discussion_r106792956
X-GitHub-Login: ndowens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/vogl/default.nix b/pkgs/development/tools/vogl/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +        };
> +
> +  nativeBuildInputs = [
> +    makeQtWrapper pkgconfig
> +  ];
> +
> +  buildInputs = [
> +    cmake git pkgconfig wget zip

pkgconfig is already in nativeBuildInputs, shouldn't be in buildInputs as well
