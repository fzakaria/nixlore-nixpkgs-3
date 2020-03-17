From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tailscale: init at 0.96-33
Date: Tue, 17 Mar 2020 04:33:57 +0000
Message-ID: <82537.rc393440035@nixpkgs.nixlore.dev>
In-Reply-To: <82537.patch.415b3acf323d@nixpkgs.nixlore.dev>
References: <82537@nixpkgs.nixlore.dev> <82537.patch.415b3acf323d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82537#discussion_r393440035
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/tailscale/default.nix b/pkgs/servers/tailscale/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "tailscale";
> +    repo = "tailscale";
> +    rev = "19cc4f8b8ecfdc16136d8489a1c2b899f556fda7";
> +    sha256 = "0kcf3mz7fs15dm1dnkvrmdkm3agrl1zlg9ngb7cwfmvkkw1rkl6i";
> +  };
> +
> +  buildInputs = [ makeWrapper ];

```suggestion
  nativeBuildInputs = [ makeWrapper ];
```
