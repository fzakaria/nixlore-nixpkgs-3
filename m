From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] fitnesstrax: init at 0.1.0
Date: Thu, 26 Mar 2020 19:26:59 +0000
Message-ID: <83336.rc398835587@nixpkgs.nixlore.dev>
In-Reply-To: <83336.patch.677618682a1a@nixpkgs.nixlore.dev>
References: <83336@nixpkgs.nixlore.dev> <83336.patch.677618682a1a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83336#discussion_r398835587
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/fitnesstrax/default.nix b/pkgs/applications/misc/fitnesstrax/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  name = "fitnesstrax-${version}";
> +  version = "0.1.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "luminescent-dreams";
> +    repo = "fitnesstrax";
> +    rev = "516a9e48978ac0f90bbbeade34d626211ccb78a3";

do you have a tag in your repo? then you could do `rev = version;`
