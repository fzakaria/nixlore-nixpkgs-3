From: "mmahut" <mmahut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mpssh: init at 1.3.3
Date: Tue, 04 Jun 2019 18:27:23 +0000
Message-ID: <62662.rc290434185@nixpkgs.nixlore.dev>
In-Reply-To: <62662.patch.e6980dce6d64@nixpkgs.nixlore.dev>
References: <62662@nixpkgs.nixlore.dev> <62662.patch.e6980dce6d64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62662#discussion_r290434185
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/mpssh/default.nix b/pkgs/tools/networking/mpssh/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "mpssh";
> +  version = "1.3.3";
> +
> +  src = fetchFromGitHub {
> +    sha256 = "0iibzb9qrwf9wsmp2b8j76qw66ql8fw5jx02x82a22fsaznb5dng";
> +    rev = "${version}";
> +    repo = "mpssh";

I would use ``${pname}``.
