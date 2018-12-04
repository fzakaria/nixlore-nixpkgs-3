From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] Add flexmock, sqlalchemy-utils, pgpy, and py-gfm
Date: Tue, 04 Dec 2018 19:02:13 +0000
Message-ID: <50328.rc238795867@nixpkgs.nixlore.dev>
In-Reply-To: <50328.rc238792258@nixpkgs.nixlore.dev>
References: <50328@nixpkgs.nixlore.dev> <50328.rc238792258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50328#discussion_r238795867
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sshpubkeys/default.nix b/pkgs/development/python-modules/sshpubkeys/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +    inherit pname version;
> +    sha256 = "b388399caeeccdc145f06fd0d2665eeecc545385c60b55c282a15a022215af80";
> +  };
> +
> +  buildInputs = [ cryptography ecdsa ];
> +
> +  # For some reason nix can't find the "tests" module.
> +  doCheck = false;

Please also add a comment above it explaining why we have to use github.
