From: "giomf" <giomf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mitos: init at 0.4.0
Date: Sun, 25 Oct 2026 15:12:29 +0000
Message-ID: <576743.rc4371299850@nixpkgs.nixlore.dev>
In-Reply-To: <576743.rc4370695133@nixpkgs.nixlore.dev>
References: <576743@nixpkgs.nixlore.dev> <576743.rc4370695133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576743#discussion_r4371299850
X-GitHub-Login: giomf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261025151229.BLUD3AS8y0D85TT1uHmE7CnI8eSeTAMTGbuUpk6QjK0@z>

> diff --git a/pkgs/by-name/mi/mitos/package.nix b/pkgs/by-name/mi/mitos/package.nix
> @@ -0,0 +1,117 @@
> [...]
> +        ${lib.concatMapAttrsStringSep "\n" (
> +          _: grammar:
> +          let
> +            file = "$out/grammars/${lib.replaceStrings [ "_" ] [ "-" ] grammar.language}$ext";
> +          in
> +          ''
> +            install -D ${grammar}/parser ${file}
> +            ${lib.getExe removeReferencesTo} -t ${grammar} ${file}

Symlinks would work, but only if the real file name is known at eval time. `generate_grammars.py` turns every _ into - in `grammars.json`, and that cannot be reversed (ssh-client-config could have been ssh_client_config). The clean fix is to also store the original name in the generator, then a plain `linkFarm` would do, but that touches `helix` and `steelix`.
