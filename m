From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] systemd: add systemd-importd
Date: Mon, 21 Oct 2019 00:22:58 +0000
Message-ID: <70352.rc336807851@nixpkgs.nixlore.dev>
In-Reply-To: <70352.r304290646@nixpkgs.nixlore.dev>
References: <70352@nixpkgs.nixlore.dev> <70352.r304290646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70352#discussion_r336807851
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/gnupg/minimal.nix b/pkgs/tools/security/gnupg/minimal.nix
> @@ -0,0 +1,38 @@
> [...]
> +    version = p.version;
> +
> +    src = p.src;
> +
> +    nativeBuildInputs = p.nativeBuildInputs;
> +    buildInputs = p.buildInputs;
> +
> +    configureFlags = p.configureFlags ++ [ "--disable-sqlite" ];

please add this logic to the main gnupg derivation, like it's done with pcsclite.
