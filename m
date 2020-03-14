From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cadence: fix dbus,libjack and missing dependancies
Date: Sat, 14 Mar 2020 21:29:47 +0000
Message-ID: <81098.rc392620785@nixpkgs.nixlore.dev>
In-Reply-To: <81098.rc385129786@nixpkgs.nixlore.dev>
References: <81098@nixpkgs.nixlore.dev> <81098.rc385129786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81098#discussion_r392620785
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/cadence/default.nix b/pkgs/applications/audio/cadence/default.nix
> @@ -65,10 +83,11 @@
> [...]
> -      --set PYTHONPATH "$PYTHONPATH:${outRef}/share/cadence" \
> -      ''${qtWrapperArgs[@]} \
> -      --add-flags "-O ${source}"
> +    makeQtWrapper ${source} ${script} \
> +      --prefix PATH : "${lib.makeBinPath [
> +        jack_capture # cadence-render
> +        pulseaudioFull # cadence, cadence-session-start
> +        ]}"

@worldofpeace The wrapped python interpreter contains hard-coded references to the correct paths. There is no need to set `PYTHONPATH` when using `withPackages`.
