From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] betaflight-configurator: init at 10.5.1
Date: Wed, 06 Feb 2019 15:07:18 +0000
Message-ID: <53013.rc254308310@nixpkgs.nixlore.dev>
In-Reply-To: <53013.rc253976468@nixpkgs.nixlore.dev>
References: <53013@nixpkgs.nixlore.dev> <53013.rc253976468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53013#discussion_r254308310
X-GitHub-Login: wucke13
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

The script itself must now the `$out` path of the `betaflight-configurator` package. How can I do that with `writeShellScriptBin`? I will update the PR with my current approach (though it's not working) to clarify the problem.
