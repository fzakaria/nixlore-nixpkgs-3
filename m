From: "ankhers" <ankhers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] erlang: refactor: build packages per Erlang/OTP version.
Date: Mon, 19 Jun 2017 14:34:56 +0000
Message-ID: <26668.rc122724331@nixpkgs.nixlore.dev>
In-Reply-To: <26668.patch.505508a813d7@nixpkgs.nixlore.dev>
References: <26668@nixpkgs.nixlore.dev> <26668.patch.505508a813d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26668#discussion_r122724331
X-GitHub-Login: ankhers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/beam.xml b/doc/languages-frameworks/beam.xml
> @@ -181,6 +240,27 @@ $ nix-env -f &quot;&lt;nixpkgs&gt;&quot; -iA beamPackages.ibrowse
> [...]
> +        { buildHex, buildMix, plug, absinthe }:
> +        buildHex {
> +          name = "absinthe_plug";
> +          version = "1.0.0";
> +          sha256 =
> +              "08459823fe1fd4f0325a8bf0c937a4520583a5a26d73b193040ab30a1dfc0b33";
> +          builder = buildMix;
> +          beamDeps  = [ plug absinthe];

This is just stylistic, but maybe put a space between "absinthe" and the closing "]".
