From: "gleber" <gleber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Generalize building of Elixir interpreter
Date: Tue, 27 Jun 2017 17:42:20 +0000
Message-ID: <26716.rc124345607@nixpkgs.nixlore.dev>
In-Reply-To: <26716.rc124184665@nixpkgs.nixlore.dev>
References: <26716@nixpkgs.nixlore.dev> <26716.rc124184665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26716#discussion_r124345607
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

If you end up not using the Erlang-specific getVersion, then please delete it in this PR.

IMO the circular dependency is not a problem, since this is a lazy language - it is actually full of circular dependencies (at least at data level).

I think there might be a better solution - to make sure that `erlangR16.version` is actually `16.3.1` and hide the fact that Erlang/OTP had funny versioning.

Feel free to choose any of the discussed solutions, I do not think this is important enough to stall this PR any longer.
