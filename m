From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slither: init at 0.3.0
Date: Mon, 10 Dec 2018 21:55:00 +0000
Message-ID: <50957.rc240395345@nixpkgs.nixlore.dev>
In-Reply-To: <50957.rc240389976@nixpkgs.nixlore.dev>
References: <50957@nixpkgs.nixlore.dev> <50957.rc240389976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50957#discussion_r240395345
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/slither-analyzer/default.nix b/pkgs/development/python-modules/slither-analyzer/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  disabled = pythonOlder "3.6";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "10vrcqm371kqmf702xmqmzimv3xgrn3k3ip06nr1l6gnj3jk138g";
> +  };
> +
> +  buildInputs = [ makeWrapper ];

Out of curiosity: how come? The [java manual](https://nixos.org/nixpkgs/manual/#sec-language-java) uses `buildInputs`, same as other packages.
