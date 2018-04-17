From: "badmutex" <badmutex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add TLAPS and TLA+ Toolbox
Date: Tue, 17 Apr 2018 02:24:30 +0000
Message-ID: <38589.rc181936769@nixpkgs.nixlore.dev>
In-Reply-To: <38589.rc180334795@nixpkgs.nixlore.dev>
References: <38589@nixpkgs.nixlore.dev> <38589.rc180334795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38589#discussion_r181936769
X-GitHub-Login: badmutex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/tlaplus/toolbox.nix b/pkgs/applications/science/logic/tlaplus/toolbox.nix
> @@ -0,0 +1,80 @@
> [...]
> +      "$out/toolbox/toolbox"
> +
> +    echo "cd $(echo $out/toolbox); ./toolbox -data ~/.tla-toolbox \"$@\"" \
> +      > "$out/bin/tla-toolbox"
> +
> +    chmod +x $out/bin/tla-toolbox
> +
> +    wrapProgram "$out/bin/tla-toolbox" \

Thanks for pointing that out!
Adapted to use `makeWrapper`.
