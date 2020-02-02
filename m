From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fusee-interface-tk: init at 1.0.0
Date: Sun, 02 Feb 2020 10:36:15 +0000
Message-ID: <79082.rc373835386@nixpkgs.nixlore.dev>
In-Reply-To: <79082.patch.27fd4c95261d@nixpkgs.nixlore.dev>
References: <79082@nixpkgs.nixlore.dev> <79082.patch.27fd4c95261d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79082#discussion_r373835386
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/fusee-interface-tk/default.nix b/pkgs/applications/misc/fusee-interface-tk/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +    owner = "nh-server";
> +    repo = "fusee-interfacee-tk";
> +    rev = "3053a5ffef8efb5ae3da9666f8f53285c5a904b2";
> +    sha256 = "0ycsxv71b5yvkcawxmcnmywxfvn8fdg1lyq71xdw7qrskxv5fgq7";
> +  };
> +
> +  nativeBuildInputs = [ makeWrapper ];
> +  buildInputs = [ pythonEnv ];

Maybe something like:
```suggestion
  propagatedBuildInputs = [ tkinter pyusb ];
```
