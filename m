From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] fitnesstrax: init at 0.1.0
Date: Fri, 03 Apr 2020 23:31:26 +0000
Message-ID: <83336.rc403383390@nixpkgs.nixlore.dev>
In-Reply-To: <83336.patch.677618682a1a@nixpkgs.nixlore.dev>
References: <83336@nixpkgs.nixlore.dev> <83336.patch.677618682a1a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83336#discussion_r403383390
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/fitnesstrax/default.nix b/pkgs/applications/misc/fitnesstrax/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  name = "fitnesstrax";
> +  version = "0.1.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "luminescent-dreams";
> +    repo = "fitnesstrax";
> +    rev = "${name}-${version}";

you should switch the `name` attr to `pname` at a lower level they are concatenated like `${pname}-${version}` to make `name` But it's not available at an attribute level. Currently the derivation name is just `fitnesstrax`.
