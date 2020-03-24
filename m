From: "kwohlfahrt" <kwohlfahrt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] quartus: expose CLI executables + increase device support
Date: Tue, 24 Mar 2020 11:00:44 +0000
Message-ID: <83234.rc397066667@nixpkgs.nixlore.dev>
In-Reply-To: <83234.rc397051039@nixpkgs.nixlore.dev>
References: <83234@nixpkgs.nixlore.dev> <83234.rc397051039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83234#discussion_r397066667
X-GitHub-Login: kwohlfahrt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/quartus-prime/default.nix b/pkgs/applications/editors/quartus-prime/default.nix
> @@ -110,10 +138,40 @@ in buildFHSUserEnv {
> [...]
> +    for executable in $EXECUTABLES; do
> +        echo "#!${stdenv.shell}" >> $out/$executable
> +        echo "$WRAPPER ${quartus}/$executable \$@" >> $out/$executable
> +    done
> +
> +    cd $out
> +    chmod +x $EXECUTABLES
> +    ln --symbolic --relative --target-directory ./bin $EXECUTABLES

Sure. This just links all the executables into `$out/bin`, so if you do `nix run quartus-prime-lite` you get them added to your `$PATH`.
