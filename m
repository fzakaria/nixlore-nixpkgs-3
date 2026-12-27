From: "evanwporter" <evanwporter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] janet-lsp: init at 0.0.13
Date: Sun, 27 Dec 2026 20:30:29 +0000
Message-ID: <607869.rc5068326624@nixpkgs.nixlore.dev>
In-Reply-To: <607869.patch.b8e05aad7776@nixpkgs.nixlore.dev>
References: <607869@nixpkgs.nixlore.dev> <607869.patch.b8e05aad7776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607869#discussion_r5068326624
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261227203029.Ij496YvGmd7jgD92ncsoCzvTTkFbV74fTfDSVDxhJL4@z>

> diff --git a/pkgs/by-name/ja/janet-lsp/package.nix b/pkgs/by-name/ja/janet-lsp/package.nix
> @@ -0,0 +1,92 @@
> [...]
> +
> +  buildPhase = ''
> +    runHook preBuild
> +
> +    # Manually construct the dependencies; we don't have Janet builder yet.
> +    modpath=janet_modules
> +    mkdir $modpath
> +    ln -s ${spork}/lib/janet/spork $modpath/spork

Iirc spork only has an out but for future compatibility i think it would be better to use lib.getLib

https://noogle.dev/f/lib/getLib/
