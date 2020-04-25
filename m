From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mate.mate-tweak: init at 20.10.0
Date: Sat, 25 Apr 2020 12:26:32 +0000
Message-ID: <85955.rc415052691@nixpkgs.nixlore.dev>
In-Reply-To: <85955.r400388620@nixpkgs.nixlore.dev>
References: <85955@nixpkgs.nixlore.dev> <85955.r400388620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85955#discussion_r415052691
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/mate-tweak/default.nix b/pkgs/tools/misc/mate-tweak/default.nix
> @@ -0,0 +1,84 @@
> [...]
> +    mv -v $dataLoc/lib/* $out/lib
> +  '';
> +
> +  postFixup = ''
> +    sed -i "s|usr|run/current-system/sw|g" $out/bin/.mate-tweak-wrapped
> +  '';
> +
> +  propagatedBuildInputs = with python3.pkgs; [

Put this next to `buildInputs` (just after it). The expression may become more readable. Also use `python3Packages`.
