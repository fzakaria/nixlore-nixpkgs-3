From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qpaeq: init at 13.0
Date: Fri, 27 Dec 2019 06:53:25 +0000
Message-ID: <76321.rc361595435@nixpkgs.nixlore.dev>
In-Reply-To: <76321.rc361584701@nixpkgs.nixlore.dev>
References: <76321@nixpkgs.nixlore.dev> <76321.rc361584701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76321#discussion_r361595435
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/pulseaudio/qpaeq.nix b/pkgs/servers/pulseaudio/qpaeq.nix
> @@ -0,0 +1,51 @@
> [...]
> +mkDerivation rec {
> +  pname = "qpaeq";
> +  inherit (pulseaudio) version src;
> +
> +  buildInputs = [
> +    (
> +      (python3.withPackages(ps: with ps; [ pyqt5 dbus-python sip ]))
> +      .override(args: { ignoreCollisions = true; })

sipconfig.py

It's because pyqt5 does provide it, but without the metadata
