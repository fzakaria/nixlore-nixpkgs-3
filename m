From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] Add flexmock, sqlalchemy-utils, pgpy, and py-gfm
Date: Tue, 04 Dec 2018 18:52:36 +0000
Message-ID: <50328.rc238792258@nixpkgs.nixlore.dev>
In-Reply-To: <50328.patch.089ec38b00f3@nixpkgs.nixlore.dev>
References: <50328@nixpkgs.nixlore.dev> <50328.patch.089ec38b00f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50328#discussion_r238792258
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

Seems something is not right with the pypi tarball.
Everything works fine when I use the github repo.

```nix
src = fetchFromGitHub {
    owner = "ojarva";
    repo = "python-sshpubkeys";
    rev = "v${version}";
    sha256 = "0000000000000000000000000000000000000000000000000000"; # change this
};
```
