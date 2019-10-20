From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obinskit: init at 1.1.1
Date: Sun, 20 Oct 2019 20:07:26 +0000
Message-ID: <71259.rc336794812@nixpkgs.nixlore.dev>
In-Reply-To: <71259.patch.e0ec7b7359ff@nixpkgs.nixlore.dev>
References: <71259@nixpkgs.nixlore.dev> <71259.patch.e0ec7b7359ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71259#discussion_r336794812
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/obinskit/default.nix b/pkgs/applications/misc/obinskit/default.nix
> @@ -0,0 +1,81 @@
> [...]
> +    patchelf \
> +      --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" \
> +      --set-rpath "$out/lib:${atomEnv.libPath}:${libPath}" \
> +      $out/opt/obinskit/obinskit
> +
> +    wrapProgram $out/opt/obinskit/obinskit \
> +      --prefix LD_LIBRARY_PATH : "${atomEnv.libPath}:${libPath}"
> +  '';

this is a little redundant with the patchelf command you have, you should be able to remove this
