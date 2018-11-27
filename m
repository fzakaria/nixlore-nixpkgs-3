From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rmount: init at 1.0.1
Date: Tue, 27 Nov 2018 01:55:39 +0000
Message-ID: <48120.rc236495053@nixpkgs.nixlore.dev>
In-Reply-To: <48120.patch.f0ff0c9313a0@nixpkgs.nixlore.dev>
References: <48120@nixpkgs.nixlore.dev> <48120.patch.f0ff0c9313a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48120#discussion_r236495053
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/rmount/default.nix b/pkgs/tools/filesystems/rmount/default.nix
> @@ -12,23 +11,24 @@ stdenv.mkDerivation rec {
> [...]
> +    cp ${src}/rmount.bash $out/bin/rmount
>      cp ${src}/config.json $out/share/config.json
> -    chmod +x $out/bin/rmount-noenv
> +    chmod +x $out/bin/rmount
>  
> -    makeWrapper $out/bin/rmount-noenv $out/bin/rmount \
> -    --prefix PATH : ${lib.makeBinPath [ nmap jq cifs-utils sshfs ]}
> +    wrapProgram $out/bin/rmount --prefix PATH : ${lib.makeBinPath [ nmap jq cifs-utils sshfs ]}

`lib` can be removed from the parameters up top, and `stdenv.lib.makeBinPath` used here.

In Nixpkgs there are 205 `stdenv.lib.makeBinPath` and 109 `lib.makeBinPath`, making the former preferred.

If you're curious, `stdenv.lib` is the same as `lib`.

```
nix-repl> stdenv.lib == lib
[...]
true
```
