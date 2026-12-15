From: "ToasterUwU" <ToasterUwU@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] nori, nori-cli: init at 1.3.5
Date: Tue, 15 Dec 2026 21:30:00 +0000
Message-ID: <585652.rc4937101487@nixpkgs.nixlore.dev>
In-Reply-To: <585652.patch.f1e44a73986a@nixpkgs.nixlore.dev>
References: <585652@nixpkgs.nixlore.dev> <585652.patch.f1e44a73986a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585652#discussion_r4937101487
X-GitHub-Login: ToasterUwU
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261215213000.uWpFFQO5cdp13B9vdclAemg6wl89kL0bKX_shEDcKJM@z>

> diff --git a/pkgs/by-name/no/nori/package.nix b/pkgs/by-name/no/nori/package.nix
> @@ -0,0 +1,157 @@
> [...]
> +    description = "Desktop music player for Navidrome, Subsonic, YouTube Music, SoundCloud and local files";
> +    homepage = "https://norifm.com";
> +    changelog = "https://github.com/norifm/nori/blob/v${common.version}/CHANGELOG.md";
> +    license = lib.licenses.agpl3Plus;
> +    maintainers = with lib.maintainers; [ juanqp07 ];
> +    mainProgram = "nori";
> +    platforms = [ "x86_64-linux" ];
> +    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];

I assume this was added for the Skia part that gets pulled in, if thats the case thats fine, but it also need the from source equivalent since the program itself is compiled by the package.
Making a little comment behind each of these for what they apply to is good practice
