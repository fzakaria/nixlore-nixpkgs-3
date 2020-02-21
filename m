From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clingcon: init at 3.3.0
Date: Fri, 21 Feb 2020 22:29:26 +0000
Message-ID: <80719.rc382836826@nixpkgs.nixlore.dev>
In-Reply-To: <80719.patch.202c2a8effa5@nixpkgs.nixlore.dev>
References: <80719@nixpkgs.nixlore.dev> <80719.patch.202c2a8effa5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80719#discussion_r382836826
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/potassco/clingcon.nix b/pkgs/applications/science/logic/potassco/clingcon.nix
> @@ -0,0 +1,39 @@
> [...]
> +  cmakeFlags = [
> +    "-DCLINGCON_MANAGE_RPATH=ON"
> +    "-DCLINGO_BUILD_WITH_PYTHON=OFF"
> +    "-DCLINGO_BUILD_WITH_LUA=OFF"
> +  ];
> +
> +  meta = {
> +    inherit version;

I'm not sure this is needed. Did you read it is required in the documentation? Most derivations don't have this.
