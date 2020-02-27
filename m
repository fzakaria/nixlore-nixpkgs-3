From: "bignaux" <bignaux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cadence: fix dbus,libjack and missing dependancies
Date: Thu, 27 Feb 2020 17:15:32 +0000
Message-ID: <81098.rc385251849@nixpkgs.nixlore.dev>
In-Reply-To: <81098.rc385129786@nixpkgs.nixlore.dev>
References: <81098@nixpkgs.nixlore.dev> <81098.rc385129786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81098#discussion_r385251849
X-GitHub-Login: bignaux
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

python3 seems to be better than python3Packages, then no need for propagatedBuildInputs and such things in the wrapper. I test heavily to catch others bugs. BTW, i've another thing i'd fix, and i've no idea how to do that properly, I need /nix/store/v433wawv8hl23kb2c2qk0lgg86sainc1-a2jmidid-8/share/dbus-1/services/org.gna.home.a2jmidid.service to be activated .
we can complete with a :

  postInstall = ''
    # D-Bus activation
    install -Dm755 ${a2jmidid}/share/dbus-1/services/org.gna.home.a2jmidid.service -t $out/share/dbus-1/services/
  ''
but user need to reboot for the service to be activated by dbus. There is a lot of issue with dbus activation #17943 for example.
