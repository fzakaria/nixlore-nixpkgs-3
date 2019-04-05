From: "zookatron" <zookatron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sublime-merge: init at 1107
Date: Fri, 05 Apr 2019 16:03:06 +0000
Message-ID: <58994.rc272650927@nixpkgs.nixlore.dev>
In-Reply-To: <58994.rc272446991@nixpkgs.nixlore.dev>
References: <58994@nixpkgs.nixlore.dev> <58994.rc272446991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58994#discussion_r272650927
X-GitHub-Login: zookatron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/sublime-merge/common.nix b/pkgs/applications/version-management/sublime-merge/common.nix
> @@ -0,0 +1,107 @@
> [...]
> +      wrapProgram $out/sublime_merge \
> +        --set LD_PRELOAD "${libredirect}/lib/libredirect.so" \
> +        --set NIX_REDIRECTS ${builtins.concatStringsSep ":" redirects} \
> +        "''${gappsWrapperArgs[@]}"
> +    '';
> +  };
> +in stdenv.mkDerivation {
> +  name = "sublime-merge-${buildVersion}";

Hi @tadeokondrak, thanks for the feedback. I was having trouble finding documentation on exactly when to use `pname` vs `name`. Am I correct in understanding that you should use `pname` when you have a separate `version` attribute and `name` when the version is part of the name?
