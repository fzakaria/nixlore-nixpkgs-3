From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qpaeq: init at 13.0
Date: Thu, 26 Dec 2019 11:54:33 +0000
Message-ID: <76321.rc361440161@nixpkgs.nixlore.dev>
In-Reply-To: <76321.rc361382787@nixpkgs.nixlore.dev>
References: <76321@nixpkgs.nixlore.dev> <76321.rc361382787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76321#discussion_r361440161
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/pulseaudio/qpaeq.nix b/pkgs/servers/pulseaudio/qpaeq.nix
> @@ -0,0 +1,45 @@
> [...]
> +
> +  installPhase = ''
> +    install -D ${qp} $out/bin/qpaeq
> +    '';
> +
> +  postPatch = ''
> +    sed 's|dbus.mainloop.pyqt5|dbus.mainloop.glib|g' -i ${qp}
> +    sed 's|DBusQtMainLoop|DBusGMainLoop|g' -i ${qp}

What is the error message? I would expect the `dbus.mainloop.pyqt5` made available by `pyqt5` package.
