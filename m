From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] simplenote: 1.1.3 -> 1.8.0
Date: Sun, 22 Sep 2019 22:05:13 +0000
Message-ID: <69266.rc326921719@nixpkgs.nixlore.dev>
In-Reply-To: <69266.patch.3f4a464efb32@nixpkgs.nixlore.dev>
References: <69266@nixpkgs.nixlore.dev> <69266.patch.3f4a464efb32@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69266#discussion_r326921719
X-GitHub-Login: jonringer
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

the meta.platforms section should be evaluated which will yield that darwin isn't supported
