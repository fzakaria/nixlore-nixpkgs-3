From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] teleport: init at v2.4.0
Date: Wed, 17 Jan 2018 01:30:16 +0000
Message-ID: <33853.rc161935904@nixpkgs.nixlore.dev>
In-Reply-To: <33853.rc161524738@nixpkgs.nixlore.dev>
References: <33853@nixpkgs.nixlore.dev> <33853.rc161524738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33853#discussion_r161935904
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/teleport/default.nix b/pkgs/servers/teleport/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +    cd $NIX_BUILD_TOP/go/bin
> +    zip -q -A teleport
> +    popd
> +    '';
> +
> +  dontStrip = true;
> +
> +  # This repo has a private submodule "e" which fetchgit cannot handle

Correct, that was master a few days ago. Good catch. But we're not longer using deps... so meh.
