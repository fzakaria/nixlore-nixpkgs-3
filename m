From: "chris-martin" <chris-martin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stellar-core: init at 0.5.1
Date: Wed, 04 Jan 2017 03:01:38 +0000
Message-ID: <21605.rc94524010@nixpkgs.nixlore.dev>
In-Reply-To: <21605.rc94504063@nixpkgs.nixlore.dev>
References: <21605@nixpkgs.nixlore.dev> <21605.rc94504063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21605#discussion_r94524010
X-GitHub-Login: chris-martin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/altcoins/stellar-core.nix b/pkgs/applications/altcoins/stellar-core.nix
> @@ -0,0 +1,48 @@
> [...]
> +  version = "0.5.1";
> +
> +in stdenv.mkDerivation {
> +  name = "${pname}-${version}";
> +
> +  src = fetchgit {
> +    url = "https://github.com/stellar/stellar-core.git";
> +    rev = "refs/tags/v${version}";

You can't; it fails with "Bad commit hash or bad reference."
