From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cryptomator: init at 1.5.13
Date: Tue, 16 Feb 2021 20:35:19 +0000
Message-ID: <83434.rc577119861@nixpkgs.nixlore.dev>
In-Reply-To: <83434.rc576746874@nixpkgs.nixlore.dev>
References: <83434@nixpkgs.nixlore.dev> <83434.rc576746874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83434#discussion_r577119861
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/cryptomator/default.nix b/pkgs/tools/security/cryptomator/default.nix
> @@ -0,0 +1,113 @@
> [...]
> +    mkdir -p $out/bin/
> +
> +    cp buildkit/target/libs/* buildkit/target/linux-libs/* $out/usr/share/cryptomator/libs/
> +
> +    cat > $out/usr/share/cryptomator/cryptomator <<EOF
> +    #!/usr/bin/env sh
> +    exec ${openjdk}/bin/java -verbose \
> +        -cp "$out/usr/share/cryptomator/libs/*" \

It's working the script has `$out` expanded to `/nix/....`. But I will do it the proper way.
