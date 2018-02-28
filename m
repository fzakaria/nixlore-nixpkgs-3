From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Eduvpn client: init at 1.0.1
Date: Wed, 28 Feb 2018 23:19:34 +0000
Message-ID: <36122.rc171418295@nixpkgs.nixlore.dev>
In-Reply-To: <36122.rc171418171@nixpkgs.nixlore.dev>
References: <36122@nixpkgs.nixlore.dev> <36122.rc171418171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36122#discussion_r171418295
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/python-eduvpn-client/default.nix b/pkgs/applications/networking/python-eduvpn-client/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +      --replace "/usr/local" "$out"
> +  '';
> +
> +  checkInputs = with pythonPackages; [
> +    pytest pytestrunner mock
> +  ];
> +
> +  nativeBuildInputs = [ wrapGAppsHook ];

reason: https://github.com/NixOS/nixpkgs/pull/36114#discussion_r171221830
