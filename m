From: "lostnet" <lostnet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] couchdb: add support for version 3.0.0
Date: Fri, 11 Sep 2020 14:29:27 +0000
Message-ID: <84246.rc487083407@nixpkgs.nixlore.dev>
In-Reply-To: <84246.rc485746120@nixpkgs.nixlore.dev>
References: <84246@nixpkgs.nixlore.dev> <84246.rc485746120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84246#discussion_r487083407
X-GitHub-Login: lostnet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/couchdb/3.0.0.nix b/pkgs/servers/http/couchdb/3.0.0.nix
> @@ -0,0 +1,52 @@
> [...]
> +  buildPhase = ''
> +    make release
> +  '';
> +
> +  installPhase = ''
> +    mkdir -p $out
> +    cp -r rel/couchdb/* $out
> +    wrapProgram $out/bin/couchdb --suffix PATH : ${bash}/bin

The only purpose seemed to be to achieve the same as patchShebang for the original couchdb script, since patchShebang is fixing the original script, I've removed the wrapping.
