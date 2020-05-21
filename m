From: "yorickvP" <yorickvP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nottetris2: init at 2.0
Date: Thu, 21 May 2020 12:34:33 +0000
Message-ID: <87028.rc428623962@nixpkgs.nixlore.dev>
In-Reply-To: <87028.patch.29d026699b33@nixpkgs.nixlore.dev>
References: <87028@nixpkgs.nixlore.dev> <87028.patch.29d026699b33@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87028#discussion_r428623962
X-GitHub-Login: yorickvP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/nottetris2/default.nix b/pkgs/games/nottetris2/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +    owner = "Stabyourself";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "17iabh6rr8jim70n96rbhif4xq02g2kppscm8l339yqx6mhb64hs";
> +  };
> +
> +  nativeBuildInputs = [ makeWrapper ];
> +  buildInputs = [ lua love_0_7 zip ];

```suggestion
  nativeBuildInputs = [ zip ];
  buildInputs = [ love_0_7 makeWrapper ];
```
makeWrapper works as a native build input, confusingly, but zip should be native here. Lua is not needed as a direct dependency.
