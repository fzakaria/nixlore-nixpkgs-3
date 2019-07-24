From: "suhr" <suhr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] klystrack: init at 1.7.6
Date: Wed, 24 Jul 2019 22:24:26 +0000
Message-ID: <65236.rc307046622@nixpkgs.nixlore.dev>
In-Reply-To: <65236.rc307035909@nixpkgs.nixlore.dev>
References: <65236@nixpkgs.nixlore.dev> <65236.rc307035909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65236#discussion_r307046622
X-GitHub-Login: suhr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/klystrack/default.nix b/pkgs/applications/audio/klystrack/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +    repo = pname;
> +    rev = version;
> +    fetchSubmodules = true;
> +    sha256 = "1h99sm2ddaq483hhk2s3z4bjbgn0d2h7qna7l7qq98wvhqix8iyz";
> +  };
> +
> +  buildInputs = [
> +    SDL2.dev SDL2_image

`SDL2.dev` provides `sdl2-config` which is required because there's no way to specify sdl2 paths: https://github.com/kometbomb/klystrack/issues/260
