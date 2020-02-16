From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add Nixpkgs support for Dhall
Date: Sun, 16 Feb 2020 21:59:13 +0000
Message-ID: <79900.rc379936877@nixpkgs.nixlore.dev>
In-Reply-To: <79900.patch.32ed1c59b3bb@nixpkgs.nixlore.dev>
References: <79900@nixpkgs.nixlore.dev> <79900.patch.32ed1c59b3bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79900#discussion_r379936877
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/dhall-modules/Prelude.nix b/pkgs/development/dhall-modules/Prelude.nix
> @@ -0,0 +1,77 @@
> [...]
> +          buildDhallPackage {
> +            name = "Prelude-${version}";
> +
> +            code =
> +              let
> +                src = fetchFromGitHub {
> +                  owner = "dhall-lang";
> +

Usually I’m not one for syntactic nitpicking, but all these spaces between leaf assignments give me the jeebies.
