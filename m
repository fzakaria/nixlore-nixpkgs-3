From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bat-extras: init at 20200408
Date: Sun, 26 Apr 2020 06:35:34 +0000
Message-ID: <85982.rc415231752@nixpkgs.nixlore.dev>
In-Reply-To: <85982.patch.c27bd9af4e64@nixpkgs.nixlore.dev>
References: <85982@nixpkgs.nixlore.dev> <85982.patch.c27bd9af4e64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85982#discussion_r415231752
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

Oops this is actually wrong, I should be passing `--build` and then allowing the normal fixup patch after all, I think. I’m not actually sure how check phases are supposed to work in cross-compile situations, but if we are cross-compiling we need to test with the build environment and then switch to the host.
