From: "divyacote" <divyacote@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tastytrade: init at 0.83.0
Date: Tue, 06 Oct 2026 02:17:49 +0000
Message-ID: <570601.rc4190872468@nixpkgs.nixlore.dev>
In-Reply-To: <570601.rc4188564174@nixpkgs.nixlore.dev>
References: <570601@nixpkgs.nixlore.dev> <570601.rc4188564174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570601#discussion_r4190872468
X-GitHub-Login: divyacote
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261006021749.d_RXDzpmSpSkw0DG55POBxR_HpFf_PWJGhPz1sVjwc8@z>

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

Tastytrade publishes no public changelog or release notes that I can find. It's a non-free package and is not on github, and the app only shows its release notes inside the app.

Should I leave 'changelog' out or should I try to point it to something else?
