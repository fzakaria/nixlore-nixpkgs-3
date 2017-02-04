From: "pSub" <pSub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] electricsheep: 2.6.8 -> 2.7b33
Date: Sat, 04 Feb 2017 22:05:17 +0000
Message-ID: <22285.rc99476225@nixpkgs.nixlore.dev>
In-Reply-To: <22285.patch.17d74c491214@nixpkgs.nixlore.dev>
References: <22285@nixpkgs.nixlore.dev> <22285.patch.17d74c491214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22285#discussion_r99476225
X-GitHub-Login: pSub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/glee/default.nix b/pkgs/tools/graphics/glee/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  src = fetchgit {
> +    url = "https://git.code.sf.net/p/${name}/${name}";
> +    rev = "f727ec7463d514b6279981d12833f2e11d62b33d";
> +    sha256 = "13mf3s7nvmj26vr2wbcg08l4xxqsc1ha41sx3bfghvq8c5qpk2ph";
> +  };
> +
> +  buildInputs = with pkgs; [
> +    cmake mesa xorg.libX11

add cmake to `nativeBuildInputs` instead of `buildInputs`.
