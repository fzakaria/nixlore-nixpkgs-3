From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] simplenote: 1.1.3 -> 1.8.0
Date: Mon, 23 Sep 2019 08:13:49 +0000
Message-ID: <69266.rc326990846@nixpkgs.nixlore.dev>
In-Reply-To: <69266.rc326921719@nixpkgs.nixlore.dev>
References: <69266@nixpkgs.nixlore.dev> <69266.rc326921719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69266#discussion_r326990846
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/simplenote/default.nix b/pkgs/applications/misc/simplenote/default.nix
> @@ -1,64 +1,77 @@
> [...]
> +    postFixup = ''
> +      ls -ahl $out
> +      makeWrapper $out/opt/Simplenote/simplenote $out/bin/simplenote \
> +      "''${gappsWrapperArgs[@]}"
> +    '';
> +  };
> +
> +in if stdenv.isDarwin then

As @jonringer noted. `meta.platforms` is already set to `"x86_64-linux"`, which is sufficient.
