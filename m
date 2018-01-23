From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] almonds: init at 2015-12-27
Date: Tue, 23 Jan 2018 12:43:57 +0000
Message-ID: <34169.rc163231163@nixpkgs.nixlore.dev>
In-Reply-To: <34169.patch.8e8a259df4db@nixpkgs.nixlore.dev>
References: <34169@nixpkgs.nixlore.dev> <34169.patch.8e8a259df4db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34169#discussion_r163231163
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/almonds/default.nix b/pkgs/applications/science/math/almonds/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +    owner = "Tenchi2xh";
> +    repo = "Almonds";
> +    rev = version;
> +    sha256 = "0j8d8jizivnfx8lpc4w6sbqj5hq35nfz0vdg7ld80sc5cs7jr3ws";
> +  };
> +
> +  buildInputs = [
> +    pytest

Please move this into `nativeBuildInputs` and add `checkPhase = "py.test";`.
