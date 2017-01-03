From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stellar-core: init at 0.5.1
Date: Tue, 03 Jan 2017 23:14:32 +0000
Message-ID: <21605.rc94504063@nixpkgs.nixlore.dev>
In-Reply-To: <21605.patch.1dc199d9cf48@nixpkgs.nixlore.dev>
References: <21605@nixpkgs.nixlore.dev> <21605.patch.1dc199d9cf48@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21605#discussion_r94504063
X-GitHub-Login: LnL7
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

I'm pretty sure you can just use `v${version}"`
