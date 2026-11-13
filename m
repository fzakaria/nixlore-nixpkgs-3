From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hbkit: init at 0.5.1
Date: Fri, 13 Nov 2026 18:48:38 +0000
Message-ID: <550225.rc4567283384@nixpkgs.nixlore.dev>
In-Reply-To: <550225.patch.c951484e902b@nixpkgs.nixlore.dev>
References: <550225@nixpkgs.nixlore.dev> <550225.patch.c951484e902b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550225#discussion_r4567283384
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261113184838.sMSYtb8sX7fzbIijN3xTvgWjPQPW38nfc_xYtlKqwtU@z>

> diff --git a/pkgs/by-name/hb/hbkit/package.nix b/pkgs/by-name/hb/hbkit/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +    textual
> +    pynacl
> +    cryptography
> +  ];
> +
> +  postFixup = ''
> +    for exe in hbk hbk-tui; do
> +      wrapProgram "$out/bin/$exe" --set HBK_LZ4 "${liblz4}"

Do we double wrap here? Please avoid that by IIRC adding those args to makeWrapperArgs or similar
