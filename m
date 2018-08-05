From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Hylafaxplus
Date: Sun, 05 Aug 2018 14:47:40 +0000
Message-ID: <44496.rc207738985@nixpkgs.nixlore.dev>
In-Reply-To: <44496.patch.a08b633fe7b6@nixpkgs.nixlore.dev>
References: <44496@nixpkgs.nixlore.dev> <44496.patch.a08b633fe7b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44496#discussion_r207738985
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/hylafaxplus/default.nix b/pkgs/servers/hylafaxplus/default.nix
> @@ -0,0 +1,95 @@
> [...]
> +    url = "mirror://sourceforge/hylafax/hylafax-${version}.tar.gz";
> +    inherit sha256;
> +  };
> +  # Note that `configure` (and maybe `faxsetup`) are looking
> +  # for a couple of standard binaries in the `PATH` and
> +  # hardcode their absolute paths in the new package.
> +  buildInputs = [
> +    coreutils  # for `base64` command

you can assume `coreutils` to be always present.
