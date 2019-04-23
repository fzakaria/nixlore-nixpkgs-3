From: "nyanloutre" <nyanloutre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] betaflight-configurator: init at 10.5.1
Date: Tue, 23 Apr 2019 21:12:39 +0000
Message-ID: <53013.rc277874041@nixpkgs.nixlore.dev>
In-Reply-To: <53013.rc253976468@nixpkgs.nixlore.dev>
References: <53013@nixpkgs.nixlore.dev> <53013.rc253976468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53013#discussion_r277874041
X-GitHub-Login: nyanloutre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/robotics/betaflight-configurator/default.nix b/pkgs/applications/science/robotics/betaflight-configurator/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +  installPhase = ''
> +    mkdir -p $out/bin \
> +             $out/opt/${strippedName} \
> +             $out/share/icons
> +
> +    cp -r . $out/opt/${strippedName}/
> +
> +    cat <<EOF > $out/bin/${strippedName}

You could use `makeWrapper "${nwjs}/bin/nw" $out/bin/${strippedName} --add-flags "$out/opt/${strippedName}"`
