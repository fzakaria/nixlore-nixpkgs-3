From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hackertyper: init at 1.1
Date: Wed, 27 Feb 2019 13:23:39 +0000
Message-ID: <56401.rc260745134@nixpkgs.nixlore.dev>
In-Reply-To: <56401.patch.13835a5a4ca2@nixpkgs.nixlore.dev>
References: <56401@nixpkgs.nixlore.dev> <56401.patch.13835a5a4ca2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56401#discussion_r260745134
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/hackertyper/default.nix b/pkgs/tools/misc/hackertyper/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +
> +  doInstallCheck = true;
> +  installCheckPhase = ''
> +    $out/bin/hackertyper -v
> +  '';
> +
> +  meta = {

This line needs to be
```
meta = with stdenv.lib; {
```

Otherwise the licenses and maintainers aren't available below. So this breaks eval of nixpkgs.
