From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fverb: init at unstable-2020-06-09
Date: Fri, 12 Jun 2020 08:16:24 +0000
Message-ID: <85776.rc439275533@nixpkgs.nixlore.dev>
In-Reply-To: <85776.patch.c3cb2cac554b@nixpkgs.nixlore.dev>
References: <85776@nixpkgs.nixlore.dev> <85776.patch.c3cb2cac554b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85776#discussion_r439275533
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/fverb/default.nix b/pkgs/applications/audio/fverb/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +    fetchSubmodules = true;
> +  };
> +
> +  postPatch = ''
> +    patchShebangs ./dpf/utils/generate-ttl.sh
> +  '';
> +
> +  nativeBuildInputs = [ pkgconfig ];

In new expressions, `pkg-config` should be used instead of the `pkgconfig` alias.
