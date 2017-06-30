From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] toggl: init at 7.4.45
Date: Fri, 30 Jun 2017 20:32:40 +0000
Message-ID: <26510.rc125124865@nixpkgs.nixlore.dev>
In-Reply-To: <26510.patch.35fa2606427e@nixpkgs.nixlore.dev>
References: <26510@nixpkgs.nixlore.dev> <26510.patch.35fa2606427e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26510#discussion_r125124865
X-GitHub-Login: joachifm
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

What does this accomplish?
