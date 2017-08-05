From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flockit: init at 2012-08-11
Date: Sat, 05 Aug 2017 14:22:53 +0000
Message-ID: <27902.rc131522861@nixpkgs.nixlore.dev>
In-Reply-To: <27902.patch.872d8fc5c9f4@nixpkgs.nixlore.dev>
References: <27902@nixpkgs.nixlore.dev> <27902.patch.872d8fc5c9f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27902#discussion_r131522861
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/flockit/default.nix b/pkgs/tools/backup/flockit/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +    #!${bash}/bin/bash
> +    env LD_PRELOAD="$out/lib/libflockit.so" FLOCKIT_FILE_PREFIX=\$1 \''${@:2}
> +    EOI
> +    ) > $out/bin/flockit
> +    chmod +x $out/bin/flockit
> +  '';
> +
> +  meta = {

This does not seem to build on Darwin (see TravisCI), so should probably have a `platform` attribute to limit its exposure.
