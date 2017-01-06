From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] godot: init at 2.1.1-stable
Date: Fri, 06 Jan 2017 07:35:39 +0000
Message-ID: <21689.rc94909769@nixpkgs.nixlore.dev>
In-Reply-To: <21689.patch.4799971895a7@nixpkgs.nixlore.dev>
References: <21689@nixpkgs.nixlore.dev> <21689.patch.4799971895a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21689#discussion_r94909769
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/godot/default.nix b/pkgs/development/tools/godot/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +stdenv.mkDerivation rec {
> +  name    = "godot-${version}";
> +  version = "2.1.1-stable";
> +
> +  src = fetchFromGitHub {
> +    owner  = "godotengine";
> +    repo   = "godot";
> +    rev    = "3e2247ca5301ffe7a45dbda473336636540b8fa8";

A tag is a `rev` as well so you can put `rev = version` here
