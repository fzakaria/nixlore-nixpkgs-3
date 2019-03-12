From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] picotts: init at 2018-10-19
Date: Tue, 12 Mar 2019 14:06:19 +0000
Message-ID: <57486.rc264695438@nixpkgs.nixlore.dev>
In-Reply-To: <57486.patch.419d38f774ea@nixpkgs.nixlore.dev>
References: <57486@nixpkgs.nixlore.dev> <57486.patch.419d38f774ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57486#discussion_r264695438
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/picotts/default.nix b/pkgs/tools/audio/picotts/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +  name = "picotts-2018-10-19";
> +  src = fetchFromGitHub {
> +    repo = "picotts";
> +    owner = "naggety";
> +    rev = "2f86050dc5da9ab68fc61510b594d8e6975c4d2d";
> +    sha256 = "1k2mdv9llkh77jr4qr68yf0zgjqk87np35fgfmnc3rpdp538sccl";
> +  };
> +  buildInputs = [ autoconf automake libtool popt ];

I suspect `autoconf` and `automake` are only needed at compile time, so they can be moved to `nativeBuildInputs`.
```suggestion
  nativeBuildInputs = [ autoconf automake ];
  buildInputs = [ libtool popt ];
```
