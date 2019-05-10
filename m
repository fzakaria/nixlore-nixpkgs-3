From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grip-0.8: indexed grip
Date: Fri, 10 May 2019 20:01:11 +0000
Message-ID: <60182.rc283024474@nixpkgs.nixlore.dev>
In-Reply-To: <60182.r236288551@nixpkgs.nixlore.dev>
References: <60182@nixpkgs.nixlore.dev> <60182.r236288551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60182#discussion_r283024474
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/grip/default.nix b/pkgs/tools/text/grip/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  enableParallelBuilding = true;
> +
> +  patchPhase = ''
> +    sed -i -e 's/"CUSTOM-BUILD"/${version}/' src/general/config.h
> +  '';
> +
> +  meta = {
> +    description = "Fast, indexed regexp search over large file trees.";

No period at end of description
