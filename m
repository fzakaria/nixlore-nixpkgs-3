From: "evanwporter" <evanwporter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] janet-lsp: init at 0.0.13
Date: Sun, 27 Dec 2026 08:21:28 +0000
Message-ID: <607869.rc5065268356@nixpkgs.nixlore.dev>
In-Reply-To: <607869.patch.b8e05aad7776@nixpkgs.nixlore.dev>
References: <607869@nixpkgs.nixlore.dev> <607869.patch.b8e05aad7776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607869#discussion_r5065268356
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261227082128.w1H7uDR8AxsrwXABtjnBIlB_luo8SbopySb9z1kWKlU@z>

> diff --git a/pkgs/by-name/ja/janet-lsp/package.nix b/pkgs/by-name/ja/janet-lsp/package.nix
> @@ -0,0 +1,95 @@
> [...]
> +  # script expects the image in janet's default module directory, which doesn't
> +  # work in Nix, so wrap janet directly instead.
> +  installPhase = ''
> +    runHook preInstall
> +
> +    install -Dm644 build/janet-lsp.jimage -t $out/share/janet-lsp
> +
> +    makeWrapper ${lib.getExe janet} $out/bin/janet-lsp \

Janet is a native build input but is used at runtime here
