From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lkvm: init from https://git.kernel.org/pub/scm/linux/kernel/git/will/kvmtool.git
Date: Tue, 26 May 2020 22:27:38 +0000
Message-ID: <72699.rc430741923@nixpkgs.nixlore.dev>
In-Reply-To: <72699.r418721368@nixpkgs.nixlore.dev>
References: <72699@nixpkgs.nixlore.dev> <72699.r418721368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72699#discussion_r430741923
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/lkvm/default.nix b/pkgs/os-specific/linux/lkvm/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +  };
> +
> +  buildInputs = [ libbfd zlib libaio glibc glibc.static];
> +
> +  buildPhase = ''
> +    make all
> +  '';
> +  installPhase = ''

When overriding `installPhase`, you should also provide `runHook preInstall` and `runHook postInstall`. Though, in this case, it is better to rely on the default `installPhase` and set `makeFlags = [ "prefix=${placeholder "out"}" ];`.
