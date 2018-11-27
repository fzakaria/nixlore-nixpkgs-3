From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pulumi: init at 0.16.2
Date: Tue, 27 Nov 2018 03:29:55 +0000
Message-ID: <49633.rc236508991@nixpkgs.nixlore.dev>
In-Reply-To: <49633.patch.08699733bbf3@nixpkgs.nixlore.dev>
References: <49633@nixpkgs.nixlore.dev> <49633.patch.08699733bbf3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49633#discussion_r236508991
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/pulumi/default.nix b/pkgs/tools/admin/pulumi/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +    else throw "platform not ${stdenv.system} supported!";
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    cp * $out/bin/
> +  '';
> +
> +  meta = with stdenv.lib; {

Missing `meta.platforms` attribute
