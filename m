From: "acowley" <acowley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] redprl: init at 2016-09-22
Date: Fri, 23 Sep 2016 13:28:26 +0000
Message-ID: <18866.rc80243731@nixpkgs.nixlore.dev>
In-Reply-To: <18866.rc80234573@nixpkgs.nixlore.dev>
References: <18866@nixpkgs.nixlore.dev> <18866.rc80234573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18866#discussion_r80243731
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/redprl/default.nix b/pkgs/applications/science/logic/redprl/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  };
> +  buildInputs = [ mlton ];
> +  builder = builtins.toFile "builder.sh" ''
> +    source $stdenv/setup
> +    mkdir -p $out/bin
> +    cp -r $src/* .
> +    chmod -R +w src
> +    chmod -R +w src

Just to be sure? Double-plus write? 😋

That's a remnant from an earlier edit, thanks for catching it. I'll push a fix as soon as I can.
