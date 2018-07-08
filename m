From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] buildSupport: add helpers for verifying code signatures
Date: Sun, 08 Jul 2018 23:05:55 +0000
Message-ID: <43233.rc200857495@nixpkgs.nixlore.dev>
In-Reply-To: <43233.rc200857010@nixpkgs.nixlore.dev>
References: <43233@nixpkgs.nixlore.dev> <43233.rc200857010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43233#discussion_r200857495
X-GitHub-Login: matthewbauer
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

Ok did not realize that on tarball signatures! I wonder if we could put the source-based part of the hook in fetchurl then? Just have an optional attribute that is verified for us. This would also make it possible to support multiple-src derivations.
