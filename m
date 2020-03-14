From: "danderson" <danderson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tailscale: init at 0.96-33
Date: Sat, 14 Mar 2020 05:31:32 +0000
Message-ID: <82537.rc392558916@nixpkgs.nixlore.dev>
In-Reply-To: <82537.patch.415b3acf323d@nixpkgs.nixlore.dev>
References: <82537@nixpkgs.nixlore.dev> <82537.patch.415b3acf323d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82537#discussion_r392558916
X-GitHub-Login: danderson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/tailscale/default.nix b/pkgs/servers/tailscale/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "tailscale";
> +    repo = "tailscale";
> +    rev = "19cc4f8b8ecfdc16136d8489a1c2b899f556fda7";
> +    sha256 = "0kcf3mz7fs15dm1dnkvrmdkm3agrl1zlg9ngb7cwfmvkkw1rkl6i";
> +  };
> +

I forgot to ask for this earlier, but could you set CGO_ENABLED=0 here? (between the src= and goPackagePath blocks)

We disable cgo in all Tailscale binaries, to reduce external dependencies and because, as a VPN system, we need fine-grained control over DNS resolution that the libc resolver cannot give us. I don't _think_ enabling cgo would break anything right now, but it's likely to break stuff in the future, and I'd like the Nix derivation to be on-par with the rest of Tailscale's package builds.
