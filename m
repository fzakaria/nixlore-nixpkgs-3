From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] home-assistant: init at 0.62.1
Date: Tue, 23 Jan 2018 16:13:43 +0000
Message-ID: <34188.rc163294032@nixpkgs.nixlore.dev>
In-Reply-To: <34188.patch.5bf6d94473cf@nixpkgs.nixlore.dev>
References: <34188@nixpkgs.nixlore.dev> <34188.patch.5bf6d94473cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34188#discussion_r163294032
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/default.nix b/pkgs/servers/home-assistant/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +{ stdenv, python3
> +, extraPackages ? x: [] }:
> +
> +let
> +  python = python3.override {
> +    packageOverrides = self: super: {
> +      yarl = super.yarl.overridePythonAttrs (oldAttrs: rec {
> +        name = "${oldAttrs.pname}-${version}";

if yarl is without `name`, then `name` can be dropped here as well.
