From: "spinus" <spinus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] toggl: init at 7.4.45
Date: Sat, 01 Jul 2017 14:01:07 +0000
Message-ID: <26510.rc125162721@nixpkgs.nixlore.dev>
In-Reply-To: <26510.rc125124865@nixpkgs.nixlore.dev>
References: <26510@nixpkgs.nixlore.dev> <26510.rc125124865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26510#discussion_r125162721
X-GitHub-Login: spinus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/toggl/default.nix b/pkgs/misc/toggl/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  enableParallelBuilding=true;
> +  installFlags=["INSTALL_ROOT=$(out)"];
> +  qmakeFlags=["PREFIX=/"];
> +  prePatch = ''
> +    sed -i 's@/usr/local/bin/@@' ./third_party/Xcode-formatter/CodeFormatter/scripts/formatAllSources.sh
> +  '';
> +  preBuild = ''
> +    command -v perl

It checks if perl is available
