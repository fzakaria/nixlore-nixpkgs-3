From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] buildSupport: add helpers for verifying code signatures
Date: Sun, 08 Jul 2018 23:24:25 +0000
Message-ID: <43233.rc200858117@nixpkgs.nixlore.dev>
In-Reply-To: <43233.rc200857010@nixpkgs.nixlore.dev>
References: <43233@nixpkgs.nixlore.dev> <43233.rc200857010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43233#discussion_r200858117
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/samba/4.x.nix b/pkgs/servers/samba/4.x.nix
> @@ -29,6 +31,20 @@ stdenv.mkDerivation rec {
> [...]
> +
> +  signaturePublicKey = fetchpgpkey {
> +    url = https://download.samba.org/pub/samba/samba-pubkey.asc;
> +    sha256 = "1fndhq0c34va34z137gvsl9gpwjv30b06makfx8cq5vrmgiax1x1";
> +    fingerprint = "52FBC0B86D954B0843324CDC6F33915B6568B7EA";
> +  };
> +
> +  nativeBuildInputs = [ verifySignatureHook ];

Sure we can do that. I only decided against modifying fetchurl for now to avoid a rebuild-everything change. It would take several extra attributes: URL and hash of the signature file, and the public key which I would still download separately with `fetchpgpgkey` as it may be re-used for multiple projects or sources.
