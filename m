From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kjv: init at unstable-2018-12-25
Date: Tue, 23 Jul 2019 18:24:33 +0000
Message-ID: <64565.rc306466273@nixpkgs.nixlore.dev>
In-Reply-To: <64565.patch.9e3253bb72f5@nixpkgs.nixlore.dev>
References: <64565@nixpkgs.nixlore.dev> <64565.patch.9e3253bb72f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64565#discussion_r306466273
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/kjv/default.nix b/pkgs/applications/misc/kjv/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  patches = [ add-apocrypha ];
> +
> +  makeFlags = [
> +    "PREFIX=${placeholder ''out''}"
> +  ];
> +
> +  installPhase = ''
> +    mkdir -p $out/bin

We mean't to fetch this commit also https://github.com/LukeSmithxyz/kjv/commit/f4ad73539eb73f1890f4b791d8d38dd95900a4a4

Then you won't need this.
