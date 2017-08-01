From: "mpcsh" <mpcsh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Create a keybase-bin nixpkg based on the keybase binary releases
Date: Tue, 01 Aug 2017 04:52:51 +0000
Message-ID: <27825.rc130519137@nixpkgs.nixlore.dev>
In-Reply-To: <27825.rc130518945@nixpkgs.nixlore.dev>
References: <27825@nixpkgs.nixlore.dev> <27825.rc130518945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27825#discussion_r130519137
X-GitHub-Login: mpcsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/keybase-bin/default.nix b/pkgs/tools/security/keybase-bin/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +    xorg.libXtst
> +  ];
> +in
> +  stdenv.mkDerivation rec {
> +    name = "keybase-bin-${version}";
> +    # version = "1.0.25-20170714172717.73f9070";
> +    version = with builtins; replaceStrings ["+"] ["."] (fromJSON (readFile (fetchurl "http://prerelease.keybase.io.s3.amazonaws.com/update-linux-prod.json"))).version;
> +    src = builtins.fetchurl "https://s3.amazonaws.com/prerelease.keybase.io/linux_binaries/deb/keybase_${version}_amd64.deb";

@Infinisil oh neat, thanks! ~~would such a repo get added as a separate nix channel?~~ (didn't read the second link, sorry! I'll just close this PR)
