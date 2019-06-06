From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sngrep: init at 1.4.6
Date: Thu, 06 Jun 2019 20:16:06 +0000
Message-ID: <62769.rc291353299@nixpkgs.nixlore.dev>
In-Reply-To: <62769.patch.4d75d04d52d1@nixpkgs.nixlore.dev>
References: <62769@nixpkgs.nixlore.dev> <62769.patch.4d75d04d52d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62769#discussion_r291353299
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/sniffers/sngrep/default.nix b/pkgs/applications/networking/sniffers/sngrep/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +stdenv.mkDerivation rec {
> +  pname = "sngrep";
> +  version = "1.4.6";
> +
> +  src = fetchFromGitHub {
> +    owner = "irontec";
> +    repo = "${pname}";

`repo = pname;` is sufficient as `pname` is a string already. "${pname}" effectively converts pname from a string to a string and places inside an empty string
