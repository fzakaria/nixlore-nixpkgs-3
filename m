From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quadrafuzz: init at 0.1.1
Date: Wed, 30 Dec 2020 23:59:57 +0000
Message-ID: <74046.rc550360043@nixpkgs.nixlore.dev>
In-Reply-To: <74046.patch.754755052591@nixpkgs.nixlore.dev>
References: <74046@nixpkgs.nixlore.dev> <74046.patch.754755052591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74046#discussion_r550360043
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/quadrafuzz/default.nix b/pkgs/applications/audio/quadrafuzz/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +    fetchSubmodules = true;
> +  };
> +
> +  postPatch = ''
> +    patchShebangs ./dpf/utils/generate-ttl.sh
> +  '';
> +
> +  nativeBuildInputs = [ pkgconfig ];

Use `pkg-config`, `pkgconfig` is deprecated.
