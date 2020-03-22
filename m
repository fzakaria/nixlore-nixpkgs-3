From: "msteen" <msteen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rmtrash: init at 1.13
Date: Sun, 22 Mar 2020 10:41:23 +0000
Message-ID: <83061.rc396078392@nixpkgs.nixlore.dev>
In-Reply-To: <83061.patch.772202765ff3@nixpkgs.nixlore.dev>
References: <83061@nixpkgs.nixlore.dev> <83061.patch.772202765ff3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83061#discussion_r396078392
X-GitHub-Login: msteen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/rmtrash/default.nix b/pkgs/tools/misc/rmtrash/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +
> +stdenv.mkDerivation rec {
> +  pname = "rmtrash";
> +  version = "1.13";
> +
> +  src = fetchFromGitHub {
> +    owner = "PhrozenByte";
> +    repo = "rmtrash";

Maybe use `repo = pname;` instead.
