From: "gaelj" <gaelj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tastytrade: init at 0.60.0
Date: Mon, 05 Oct 2026 20:42:00 +0000
Message-ID: <570601.rc4188564174@nixpkgs.nixlore.dev>
In-Reply-To: <570601.patch.45f6ff5e8d5f@nixpkgs.nixlore.dev>
References: <570601@nixpkgs.nixlore.dev> <570601.patch.45f6ff5e8d5f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570601#discussion_r4188564174
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261005204200.5hMe5m_qKlFuHRBsNXLynceBBVLcH3SRIU3v_daLz-A@z>

> diff --git a/pkgs/by-name/ta/tastytrade/package.nix b/pkgs/by-name/ta/tastytrade/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +    ${lib.getExe' common-updater-scripts "update-source-version"} tastytrade "$version" "sha512-$hash"
> +  '';
> +
> +  meta = {
> +    description = "Desktop trading platform for stocks, options and futures";
> +    homepage = "https://tastytrade.com";
> +    license = lib.licenses.unfree;
> +    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];

add changelog. Examples:

`changelog = "https://github.com/xxx/yyy/releases/tag/${finalAttrs.src.tag}";`

`changelog = "https://github.com/xxx/yyy/blob/${finalAttrs.src.rev}/CHANGELOG.md";`
