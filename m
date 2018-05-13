From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] avocode: init at 2.26.0
Date: Sun, 13 May 2018 12:52:56 +0000
Message-ID: <40425.rc187799916@nixpkgs.nixlore.dev>
In-Reply-To: <40425.patch.9b764b143562@nixpkgs.nixlore.dev>
References: <40425@nixpkgs.nixlore.dev> <40425.patch.9b764b143562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40425#discussion_r187799916
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/avocode/default.nix b/pkgs/applications/graphics/avocode/default.nix
> @@ -0,0 +1,97 @@
> [...]
> +    genericName = "Design Inspector";
> +    categories = "Application;Development;";
> +    comment = "The bridge between designers and developers";
> +  };
> +
> +  buildInputs = [ unzip ];
> +
> +  unpackCmd = ''

no need for this because the builder already does that (though you might need `fetchzip` instead of `fetchurl`)
