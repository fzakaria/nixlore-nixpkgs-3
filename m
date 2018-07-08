From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] buildSupport: add helpers for verifying code signatures
Date: Sun, 08 Jul 2018 22:50:52 +0000
Message-ID: <43233.rc200857010@nixpkgs.nixlore.dev>
In-Reply-To: <43233.patch.376eeee3dc60@nixpkgs.nixlore.dev>
References: <43233@nixpkgs.nixlore.dev> <43233.patch.376eeee3dc60@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43233#discussion_r200857010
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

Does this work? We aren't downloading binaries here so I have no idea where the signature would be coming from. This should be not needed at all for source based builds.
