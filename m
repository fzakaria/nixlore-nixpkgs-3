From: "nihaals" <nihaals@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rex-terminal, rex-server, rex-terminfo: init
Date: Fri, 04 Dec 2026 12:04:11 +0000
Message-ID: <597185.rc4799537506@nixpkgs.nixlore.dev>
In-Reply-To: <597185.patch.536604a24b32@nixpkgs.nixlore.dev>
References: <597185@nixpkgs.nixlore.dev> <597185.patch.536604a24b32@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597185#discussion_r4799537506
X-GitHub-Login: nihaals
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261204120411.2ND08TWaas5KUfLmbZhTeBM0oYNZhBXi0znwP3tfXBk@z>

> diff --git a/pkgs/by-name/re/rex-server/terminfo.nix b/pkgs/by-name/re/rex-server/terminfo.nix
> @@ -0,0 +1,29 @@
> [...]
> +        ''
> +          # Cross builds cannot run the target CLI; use its pinned release entry
> +          entry=rex/xterm-rex.bin
> +        ''
> +    }
> +    for name in x/xterm-rex 78/xterm-rex r/rex 72/rex; do
> +      install -Dm644 "$entry" "$terminfo/share/terminfo/$name"
> +    done

Is this actually *required*? I know this is how upstream does it and their flake test checks for all 4 but I think what *actually* matters is `infocmp` finding it (already in our tests) which should be handled by `tic`'s paths alone. I only tested on Linux but `"$out/bin/rex" terminfo show | tic -x -o "$terminfo/share/terminfo" -` worked for me and was detected by the CLI (`rex terminfo status`). On macOS, `tic` should write to `72/` and `78/` itself and doesn't write to `x/` or `r/` (because it doesn't need to). This is another place where I think the upstream package does unnecessary work.
