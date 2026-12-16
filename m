From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireshark: make source hash reproducible
Date: Wed, 16 Dec 2026 19:24:31 +0000
Message-ID: <603264.rc4951846684@nixpkgs.nixlore.dev>
In-Reply-To: <603264.patch.1b1bf5679dce@nixpkgs.nixlore.dev>
References: <603264@nixpkgs.nixlore.dev> <603264.patch.1b1bf5679dce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603264#discussion_r4951846684
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wi/wireshark/package.nix b/pkgs/by-name/wi/wireshark/package.nix
> @@ -72,6 +71,9 @@ stdenv.mkDerivation (finalAttrs: {
>      owner = "wireshark";
>      tag = "v${finalAttrs.version}";
>      hash = "sha256-+fC9LSCBuQsA6c3rXfOXvm7ICU3u1K7hgupPWJgjD0E=";
> +    postFetch = ''
> +      sed -i "/^GIT_EXPORT_SUBST_D = /s/'.*'/'tag: v${finalAttrs.version}'/" $out/tools/make-version.py

It's a good practice to quote shell variables unless you really want word splitting.
