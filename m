From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] SDL_gpu: init at 20190124
Date: Fri, 12 Jul 2019 00:13:47 +0000
Message-ID: <63608.rc302787734@nixpkgs.nixlore.dev>
In-Reply-To: <63608.patch.e72a02e68ce8@nixpkgs.nixlore.dev>
References: <63608@nixpkgs.nixlore.dev> <63608.patch.e72a02e68ce8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63608#discussion_r302787734
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/SDL_gpu/default.nix b/pkgs/development/libraries/SDL_gpu/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "grimfang4";
> +    repo = "sdl-gpu";
> +    rev = "e3d350b325a0e0d0b3007f69ede62313df46c6ef";
> +    sha256 = "0kibcaim01inb6xxn4mr6affn4hm50vz9kahb5k9iz8dmdsrhxy1";
> +  };
> +
> +  buildInputs = [ cmake SDL2 libGLU ];

`cmake` should be in `nativeBuildInputs`.
