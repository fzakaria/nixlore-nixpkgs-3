From: "jb55" <jb55@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Trezor encrypt
Date: Mon, 15 Apr 2019 17:12:54 +0000
Message-ID: <58968.rc275460297@nixpkgs.nixlore.dev>
In-Reply-To: <58968.patch.4cdd7c528b5f@nixpkgs.nixlore.dev>
References: <58968@nixpkgs.nixlore.dev> <58968.patch.4cdd7c528b5f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58968#discussion_r275460297
X-GitHub-Login: jb55
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/trezorencrypt/default.nix b/pkgs/tools/misc/trezorencrypt/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  hardeningDisable = [ "fortify" ];
> +
> +  goPackagePath = "github.com/petrkr/trezorencrypt";
> +
> +  src = fetchFromGitHub {
> +    owner  = "petrkr";
> +    repo   = "trezorencrypt";
> +    rev    = "${version}";

`rev = "v${version}"`
