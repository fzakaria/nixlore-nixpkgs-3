From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lynis: init at 2.5.7
Date: Fri, 08 Dec 2017 16:38:00 +0000
Message-ID: <32419.rc155819853@nixpkgs.nixlore.dev>
In-Reply-To: <32419.patch.eda63dfabb1e@nixpkgs.nixlore.dev>
References: <32419@nixpkgs.nixlore.dev> <32419.patch.eda63dfabb1e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32419#discussion_r155819853
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/lynis/default.nix b/pkgs/tools/security/lynis/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +    repo = "${pkgName}";
> +    rev = "${version}";
> +    sha256 = "19rfkiri73bi43i4yxpqrxjzpqn5rfrkq2picja5filjv14hbyly";
> +  };
> +
> +  buildInputs = [ makeWrapper perl ];
> +
> +  patchPhase = ''

`postPatch` so as not to break the possibility of passing in patches
