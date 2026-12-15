From: "ToasterUwU" <ToasterUwU@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] nori, nori-cli: init at 1.3.5
Date: Tue, 15 Dec 2026 21:26:11 +0000
Message-ID: <585652.rc4937055480@nixpkgs.nixlore.dev>
In-Reply-To: <585652.patch.0bece11ae5eb@nixpkgs.nixlore.dev>
References: <585652@nixpkgs.nixlore.dev> <585652.patch.0bece11ae5eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585652#discussion_r4937055480
X-GitHub-Login: ToasterUwU
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261215212611.BZ42hLsb2iZgHB9SbDSdjo9HbTpSMrPRrKSLyrm60Nw@z>

> diff --git a/pkgs/by-name/no/nori-cli/package.nix b/pkgs/by-name/no/nori-cli/package.nix
> @@ -0,0 +1,90 @@
> [...]
> +  preFixup = ''
> +    gappsWrapperArgs+=(
> +      --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ libpulseaudio ]}
> +      --prefix PATH : ${lib.makeBinPath [ xdg-utils ]}
> +    )
> +  '';
> +
> +  doCheck = false;

Why no tests? If they all fail, a comment here would be good for why this was disabled. 
It should be true unless not possible.
