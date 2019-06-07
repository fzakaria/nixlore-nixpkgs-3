From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ledger-live-desktop: init at 1.12.0
Date: Fri, 07 Jun 2019 06:18:07 +0000
Message-ID: <62753.rc291464164@nixpkgs.nixlore.dev>
In-Reply-To: <62753.rc291351175@nixpkgs.nixlore.dev>
References: <62753@nixpkgs.nixlore.dev> <62753.rc291351175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62753#discussion_r291464164
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/altcoins/ledger-live-desktop/default.nix b/pkgs/applications/altcoins/ledger-live-desktop/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +
> +stdenv.mkDerivation rec {
> +  github-user = "LedgerHQ";
> +  pname = "ledger-live-desktop";
> +  version = "1.9.1";
> +
> +  src = fetchurl {
> +    url = "https://github.com/${github-user}/${pname}/releases/download/v${version}/${pname}-${version}-linux-x86_64.AppImage";

I don't see how splitting the github-user to a separate variable makes anything neater
