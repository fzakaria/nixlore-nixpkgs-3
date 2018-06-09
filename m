From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] darwin.iproute2mac: init at 1.2.1
Date: Sat, 09 Jun 2018 20:54:13 +0000
Message-ID: <41768.rc194238766@nixpkgs.nixlore.dev>
In-Reply-To: <41768.patch.dcdeaa1a2455@nixpkgs.nixlore.dev>
References: <41768@nixpkgs.nixlore.dev> <41768.patch.dcdeaa1a2455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41768#discussion_r194238766
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/iproute2mac/default.nix b/pkgs/os-specific/darwin/iproute2mac/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +    rev = "v${version}";
> +    sha256 = "1n6la7blbxza2m79cpnywsavhzsdv4gzdxrkly4dppyidjg6jy1h";
> +  };
> +
> +  buildInputs = [ python ];
> +
> +  postPatch = ''
> +    substituteInPlace src/ip.py --replace /usr/bin/python ${python}/bin/python

Can you also wrap the other commands here? darwin.network_cmds should have them all.
