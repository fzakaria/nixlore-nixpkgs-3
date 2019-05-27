From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docear: init at 1.2.0
Date: Mon, 27 May 2019 00:45:22 +0000
Message-ID: <61817.rc287621942@nixpkgs.nixlore.dev>
In-Reply-To: <61817.patch.bd95c913b897@nixpkgs.nixlore.dev>
References: <61817@nixpkgs.nixlore.dev> <61817.patch.bd95c913b897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61817#discussion_r287621942
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/docear/default.nix b/pkgs/applications/office/docear/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +  name = "${pname}-${version}";
> +
> +  src = fetchurl {
> +    url = "http://docear.org/downloads/docear_linux.tar.gz";
> +    sha256 = "1g5n7r2x4gas6dl2fbyh7v9yxdcb6bzml8n3ldmpzv1rncgjcdp4";
> +  };
> +
> +  phases = [ "unpackPhase" "installPhase" ];

You should omit this as I believe it is or will be deprecated. Either way it isn't a good idea.
