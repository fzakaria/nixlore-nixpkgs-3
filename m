From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitAndTools.gita: init at 0.7.3
Date: Mon, 11 Feb 2019 06:55:03 +0000
Message-ID: <55533.rc255391609@nixpkgs.nixlore.dev>
In-Reply-To: <55533@nixpkgs.nixlore.dev>
References: <55533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55533#discussion_r255391609
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/gita/default.nix b/pkgs/applications/version-management/gita/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +        sha256 = "05sv16m73slldsy73x9s4l3q0md5zpxzg9x9hm2gg6h1dfi6q1r0";
> +    };
> +
> +    pythonPath = with python3Packages; [
> +        pyyaml
> +    ];
> +
> +    meta = {

Usually we have `meta = with lib; {`, that way we don't need to write `lib.` in all options within meta that use lib.
