From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ams: init at 2.1.2
Date: Thu, 12 Mar 2020 12:33:55 +0000
Message-ID: <82291.rc391589502@nixpkgs.nixlore.dev>
In-Reply-To: <82291.patch.3b5ed571ee08@nixpkgs.nixlore.dev>
References: <82291@nixpkgs.nixlore.dev> <82291.patch.3b5ed571ee08@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82291#discussion_r391589502
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/ams/default.nix b/pkgs/applications/audio/ams/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +stdenv.mkDerivation rec {
> +  name = "ams";
> +  version = "2.1.2";
> +
> +  src = fetchgit {
> +    url = https://git.code.sf.net/p/alsamodular/ams.git;
> +    sha256 = "0v5lasrgghcjw47dfxzpxp93mxykimh3raz8kpzk2i7z7cnlp5wa";
> +    rev = "a47d45272a1c387c1cfc37b9e82d6245429a3117";

This does not match the commit tagged as `Release-212`: https://sourceforge.net/p/alsamodular/ams.git/ci/0fc54f81a87897fec5370bf6411a9f4ff7bac1a6/

You should use the tag name when available to prevent such mismatches.
