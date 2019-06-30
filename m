From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ledger-live-desktop: init at 1.12.0
Date: Sun, 30 Jun 2019 14:07:03 +0000
Message-ID: <62753.rc298835957@nixpkgs.nixlore.dev>
In-Reply-To: <62753.rc291351175@nixpkgs.nixlore.dev>
References: <62753@nixpkgs.nixlore.dev> <62753.rc291351175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62753#discussion_r298835957
X-GitHub-Login: bhipple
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

Possibly, but it's not a convention used elsewhere in NixPkgs, and there's some value in consistency given how huge the distribution is.  

Another consideration is that attributes at the top-level of the derivation, such as `buildInputs` or `pname` -- or your `github-user` -- make it into the hash and become part of the propagated description of the package in the derivation.  E.g., it'll show up in `nix show-derivation`, and if the github repo moves/changes names without changing src it'll change the hash and cause a rebuild.  

Not a very big deal and mostly a bike shed, but personally I'd still recommend removing it.
