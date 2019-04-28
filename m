From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] kernelshark: init at 0.9.8 & trace-cmd: 2.6 -> 2.8.3
Date: Sun, 28 Apr 2019 11:15:33 +0000
Message-ID: <60367.rc279189707@nixpkgs.nixlore.dev>
In-Reply-To: <60367.patch.c9c895062fc3@nixpkgs.nixlore.dev>
References: <60367@nixpkgs.nixlore.dev> <60367.patch.c9c895062fc3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60367#discussion_r279189707
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/trace-cmd/default.nix b/pkgs/os-specific/linux/trace-cmd/default.nix
> @@ -1,25 +1,39 @@
> [...]
> -    rev    = "refs/tags/trace-cmd-v${version}";
> -    sha256 = "15d6b7l766h2mamqgphx6l6a33b1zn0yar2h7i6b24ph6kz3idxn";
> -  };
> +  src = fetchgit srcSpec;
> +
> +  patches = [ ./fix-Makefiles.patch ];
>  
>    buildInputs = [ asciidoc libxslt ];

If these are only used for building documentation, they should go to `nativeBuildInputs`.
