From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bat-extras: init at 20200408
Date: Sun, 26 Apr 2020 06:41:18 +0000
Message-ID: <85982.rc415232787@nixpkgs.nixlore.dev>
In-Reply-To: <85982.rc415231752@nixpkgs.nixlore.dev>
References: <85982@nixpkgs.nixlore.dev> <85982.rc415231752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85982#discussion_r415232787
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/bat-extras/default.nix b/pkgs/tools/misc/bat-extras/default.nix
> @@ -0,0 +1,142 @@
> [...]
> +
> +      nativeBuildInputs = [ bash makeWrapper ];
> +      # Make the dependencies available to the tests.
> +      buildInputs = dependencies;
> +
> +      # Patch shebangs now because our tests rely on them
> +      postPatch = ''
> +        patchShebangs --host bin/${name}

That is, assuming patchShebangs won’t just ignore any shebangs already pointing to the nix store. Guess I’ll find out tomorrow.
