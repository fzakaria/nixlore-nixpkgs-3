From: "ToasterUwU" <ToasterUwU@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] nori, nori-cli: init at 1.3.5
Date: Tue, 15 Dec 2026 21:27:13 +0000
Message-ID: <585652.rc4937067925@nixpkgs.nixlore.dev>
In-Reply-To: <585652.patch.f1e44a73986a@nixpkgs.nixlore.dev>
References: <585652@nixpkgs.nixlore.dev> <585652.patch.f1e44a73986a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585652#discussion_r4937067925
X-GitHub-Login: ToasterUwU
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261215212713.2kxE7HgCVykGUoau3lGzuCg1v130CPS5al4lIAUxiGY@z>

> diff --git a/pkgs/by-name/no/nori/package.nix b/pkgs/by-name/no/nori/package.nix
> @@ -0,0 +1,157 @@
> [...]
> +  preFixup = ''
> +    gappsWrapperArgs+=(
> +      --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath runtimeLibs}
> +      --prefix PATH : ${lib.makeBinPath [ xdg-utils ]}
> +    )
> +  '';
> +
> +  doCheck = false;

Another comment or change here for the check.
