From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] omnisharp-roslyn: init at 1.32.8
Date: Sat, 23 Mar 2019 06:19:23 +0000
Message-ID: <57205.rc268384055@nixpkgs.nixlore.dev>
In-Reply-To: <57205.patch.dbb5de5de4d4@nixpkgs.nixlore.dev>
References: <57205@nixpkgs.nixlore.dev> <57205.patch.dbb5de5de4d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57205#discussion_r268384055
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/omnisharp-roslyn/default.nix b/pkgs/development/tools/omnisharp-roslyn/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  outputs = [ "out" ];
> +
> +  src = fetchurl {
> +    url = "https://github.com/OmniSharp/omnisharp-roslyn/releases/download/v${version}/omnisharp-mono.tar.gz";
> +    sha256 = "0k2a4awmzb7ppll2skyzaa94n3hxqm35ffibl0sygldk3symzwgp";
> +  };
> +
> +  buildInputs = [ makeWrapper ];

Consider moving this to `nativeBuildInputs`, which is more appropriate for build-time only inputs.
