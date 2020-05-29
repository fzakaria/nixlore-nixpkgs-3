From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] code-server: init at 3.4.1
Date: Fri, 29 May 2020 18:39:55 +0000
Message-ID: <87258.rc432668687@nixpkgs.nixlore.dev>
In-Reply-To: <87258.patch.a937391fac7e@nixpkgs.nixlore.dev>
References: <87258@nixpkgs.nixlore.dev> <87258.patch.a937391fac7e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87258#discussion_r432668687
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/code-server/default.nix b/pkgs/servers/code-server/default.nix
> @@ -0,0 +1,139 @@
> [...]
> +  # Extract the Node.js source code which is used to compile packages with
> +  # native bindings
> +  nodeSources = runCommand "node-sources" {} ''
> +    tar --no-same-owner --no-same-permissions -xf ${nodejs.src}
> +    mv node-* $out
> +  '';
> +
> +  nativeBuildInputs = [ nodejs yarn python pkgconfig zip makeWrapper git rsync ];

surely not Python 2 is needed?
