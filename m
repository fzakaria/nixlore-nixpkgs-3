From: "gaelj" <gaelj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tastytrade: init at 0.83.0
Date: Tue, 06 Oct 2026 07:33:15 +0000
Message-ID: <570601.rc4192683864@nixpkgs.nixlore.dev>
In-Reply-To: <570601.rc4188564174@nixpkgs.nixlore.dev>
References: <570601@nixpkgs.nixlore.dev> <570601.rc4188564174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570601#discussion_r4192683864
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261006073315.4uTbbHIcnAHIhsC5v-pVkRywqmjotPKNmDpaqhQ5QoI@z>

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

Fait enough, leave it out if it doesn't exist
