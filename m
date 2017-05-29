From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mcrcon: init at 0.0.5
Date: Mon, 29 May 2017 19:27:52 +0000
Message-ID: <26215.rc118978560@nixpkgs.nixlore.dev>
In-Reply-To: <26215.patch.75a94a5a28b3@nixpkgs.nixlore.dev>
References: <26215@nixpkgs.nixlore.dev> <26215.patch.75a94a5a28b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26215#discussion_r118978560
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/mcrcon/default.nix b/pkgs/tools/networking/mcrcon/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "Tiiffi";
> +    repo = "mcrcon";
> +    rev = "v${version}";
> +    sha256 = "1pwr1cjldjy8bxqpp7w03nvdpw8l4vqfnk6w6b3mf0qpap1k700z";
> +  };
> +
> +  buildInputs = [ gcc ];

are you sure there is a hard dependency on gcc? If not you can just remove this line and use the command as shown above.
