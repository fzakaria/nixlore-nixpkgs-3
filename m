From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anura: init at 20171110
Date: Sat, 11 Nov 2017 15:25:25 +0000
Message-ID: <31511.rc150385854@nixpkgs.nixlore.dev>
In-Reply-To: <31511.patch.1d668594c37e@nixpkgs.nixlore.dev>
References: <31511@nixpkgs.nixlore.dev> <31511.patch.1d668594c37e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31511#discussion_r150385854
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/anura/default.nix b/pkgs/games/anura/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  buildInputs = [ boost SDL2.dev SDL2_image SDL2_mixer SDL2_ttf glew cairo ];
> +
> +  installPhase = ''
> +      mkdir -p $out/bin
> +      install -p anura $out/bin/anura
> +  '';
> +
> +  src = fetchgit {

`fetchFromGitHub` now also has `fetchSubmodules`, so it's better to use it instead:

```
src = fetchFromGitHub {
  owner = "anura-engine";
  repo = "anura";
  rev = "fee247c573005777de9f6eb67debc83988818898";
  sha256 = "03j6ld0g8kh5x6d2qna1rrp8jzs587a5zw2qz71w5ryqn8w4jdil";
  fetchSubmodules = true;
};
```
