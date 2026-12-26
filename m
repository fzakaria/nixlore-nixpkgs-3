From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] t3code: split into t3code-cli and t3code-desktop
Date: Sat, 26 Dec 2026 01:56:10 +0000
Message-ID: <605884.rc5058254618@nixpkgs.nixlore.dev>
In-Reply-To: <605884.rc5021136757@nixpkgs.nixlore.dev>
References: <605884@nixpkgs.nixlore.dev> <605884.rc5021136757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605884#discussion_r5058254618
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261226015610.PHVskw1DpSBvv6x_-5hWavapf1-mi0q5FhY8MxU6t44@z>

> diff --git a/pkgs/by-name/t3/t3code-cli/package.nix b/pkgs/by-name/t3/t3code-cli/package.nix
> @@ -100,7 +100,7 @@ let
>  
>  in
>  symlinkJoin (finalAttrs: {
> -  pname = "t3code";
> +  pname = "t3code-cli";

I tested Playwright's `chrome-headless-shell` and it saves almost 1 GiB, but it lags behind Chromium on security updates and lacks the same sandbox fallback, so I would rather keep Chromium
