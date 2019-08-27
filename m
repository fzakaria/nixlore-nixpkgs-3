From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] magnetico: init package and service
Date: Tue, 27 Aug 2019 19:40:02 +0000
Message-ID: <64738.rc318261755@nixpkgs.nixlore.dev>
In-Reply-To: <64738.patch.fc4ca1aead49@nixpkgs.nixlore.dev>
References: <64738@nixpkgs.nixlore.dev> <64738.patch.fc4ca1aead49@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64738#discussion_r318261755
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/p2p/magnetico/default.nix b/pkgs/applications/networking/p2p/magnetico/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +    sha256 = "1f7y3z9ql079ix6ycihkmd3z3da3sfiqw2fap31pbvvjs65sg644";
> +  };
> +
> +  modSha256 = "1h9fij8mxlxfw7kxix00n10fkhkvmf8529fxbk1n30cxc1bs2szf";
> +
> +  buildInputs = [ go-bindata ];
> +  buildPhase = ''
> +    make magneticow magneticod

I think you can use `buildFlags = [ "magneticow" "magneticod" ]` for this. Overriding `make` like this is discouraged because it prevents many customizations (e.g. no `-j` is passed)
