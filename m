From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cached-nix-shell: init at 0.1.2
Date: Thu, 19 Mar 2020 23:39:39 +0000
Message-ID: <81919.rc395377961@nixpkgs.nixlore.dev>
In-Reply-To: <81919.patch.821527fae8f4@nixpkgs.nixlore.dev>
References: <81919@nixpkgs.nixlore.dev> <81919.patch.821527fae8f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81919#discussion_r395377961
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/nix/cached-nix-shell/default.nix b/pkgs/tools/nix/cached-nix-shell/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "cached-nix-shell";
> +  version = "0.1.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "xzfc";
> +    repo = pname;
> +    rev = "v" + version;

While this is not wrong, the idiomatic way to do this is `v${version}`.
