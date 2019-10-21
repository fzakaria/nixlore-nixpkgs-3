From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obinskit: init at 1.1.1
Date: Mon, 21 Oct 2019 21:35:51 +0000
Message-ID: <71259.rc337251320@nixpkgs.nixlore.dev>
In-Reply-To: <71259.rc336794812@nixpkgs.nixlore.dev>
References: <71259@nixpkgs.nixlore.dev> <71259.rc336794812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71259#discussion_r337251320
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

hmm, you're right :(

cc @worldofpeace You're better at wrapping than I am
