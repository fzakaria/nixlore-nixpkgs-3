From: "gleber" <gleber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Generalize building of Elixir interpreter
Date: Tue, 27 Jun 2017 06:07:29 +0000
Message-ID: <26716.rc124184665@nixpkgs.nixlore.dev>
In-Reply-To: <26716.patch.6db77ccef456@nixpkgs.nixlore.dev>
References: <26716@nixpkgs.nixlore.dev> <26716.patch.6db77ccef456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26716#discussion_r124184665
X-GitHub-Login: gleber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/elixir/generic-builder.nix b/pkgs/development/interpreters/elixir/generic-builder.nix
> @@ -0,0 +1,77 @@
> [...]
> +, src ? fetchFromGitHub { inherit rev sha256; owner = "elixir-lang"; repo = "elixir"; }
> +}:
> +
> +let
> +  inherit (stdenv.lib) getVersion versionAtLeast;
> +
> +in
> +  assert versionAtLeast (getVersion erlang) minimumOTPVersion;

`stdenv.lib.getVersion` does not work at least for erlangR16 (I don't remember about other versions). That's the reason I have introduced erlang-specific version of this function here:
https://github.com/NixOS/nixpkgs/blob/aba574c4faeed0a359324d9fb89c7aeffb08314d/pkgs/development/beam-modules/lib.nix#L15

Can you double check it works well for all Erlang versions present in Nixpkgs?
