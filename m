From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] undervolt: init at 0.2.8
Date: Sun, 19 Aug 2018 17:20:55 +0000
Message-ID: <44919.rc211109340@nixpkgs.nixlore.dev>
In-Reply-To: <44919.patch.e3cbeef9a859@nixpkgs.nixlore.dev>
References: <44919@nixpkgs.nixlore.dev> <44919.patch.e3cbeef9a859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44919#discussion_r211109340
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/undervolt/default.nix b/pkgs/os-specific/linux/undervolt/default.nix
> @@ -0,0 +1,29 @@
> +{ stdenv, fetchFromGitHub, python3Packages }:
> +
> +with python3Packages;

it's generally better to use `with` only with flat lists or sets; makes it easier to understand what the identifiers refer to.

In your particular case, removing the `with` statement, then changing `buildPythonApplication` to `python3Packages.buildPythonApplication` works fine.

(Using `with stdenv.lib` in meta is fine)
