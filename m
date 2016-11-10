From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] xcbuild: add wrapper
Date: Thu, 10 Nov 2016 20:12:13 +0000
Message-ID: <16540.rc87476060@nixpkgs.nixlore.dev>
In-Reply-To: <16540.rc87397061@nixpkgs.nixlore.dev>
References: <16540@nixpkgs.nixlore.dev> <16540.rc87397061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16540#discussion_r87476060
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/apple-source-releases/adv_cmds/xcode.nix b/pkgs/os-specific/darwin/apple-source-releases/adv_cmds/xcode.nix
> @@ -0,0 +1,37 @@
> [...]
> +
> +    for n in 1 8; do
> +      mkdir -p $out/share/man/man$n
> +      install */*.$n $out/share/man/man$n
> +    done
> +
> +    mkdir -p $out/System/Library/LaunchDaemons
> +    install fingerd/finger.plist $out/System/Library/LaunchDaemons

Yeah, this was just for completeness because once "xcodebuild install" is used it should just perform this step automatically.
