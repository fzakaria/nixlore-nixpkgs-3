From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graphviz: cleanup, use autoreconfHook, source from GitLab
Date: Sat, 16 Dec 2017 11:41:20 +0000
Message-ID: <32731.rc157340325@nixpkgs.nixlore.dev>
In-Reply-To: <32731.patch.fcabea616e8e@nixpkgs.nixlore.dev>
References: <32731@nixpkgs.nixlore.dev> <32731.patch.fcabea616e8e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32731#discussion_r157340325
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/graphviz/base.nix b/pkgs/tools/graphics/graphviz/base.nix
> @@ -0,0 +1,59 @@
> [...]
> +      --replace /usr/bin/vi '$(command -v vi)' \
> +      --replace /usr/bin/vim '$(command -v vim)' \
> +      --replace /usr/bin/vimdot $out/bin/vimdot \
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    homepage = https://graphviz.org;
> +    description = "Praph visualization tools";

Typo here, I think
