From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xrdp: 0.9.9 -> 0.9.12, refactor
Date: Wed, 26 Oct 2022 23:13:36 +0000
Message-ID: <83922.rc1006263590@nixpkgs.nixlore.dev>
In-Reply-To: <83922.patch.d68135c80333@nixpkgs.nixlore.dev>
References: <83922@nixpkgs.nixlore.dev> <83922.patch.d68135c80333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83922#discussion_r1006263590
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/remote/xrdp/default.nix b/pkgs/applications/networking/remote/xrdp/default.nix
> @@ -1,105 +1,95 @@
> [...]
> +    rm $out/etc/xrdp/{rsakeys.ini,key.pem,cert.pem}
> +
> +    cp $src/keygen/openssl.conf $out/share/xrdp/openssl.conf
> +
> +    substituteInPlace $out/etc/xrdp/sesman.ini --replace /etc/xrdp/pulse $out/etc/xrdp/pulse
> +
> +    # remove all session types except Xorg (they are not supported by this setup)
> +    ${perl}/bin/perl -i -ne 'print unless /\[(X11rdp|Xvnc|console|vnc-any|sesman-any|rdp-any|neutrinordp-any)\]/ .. /^$/' $out/etc/xrdp/xrdp.ini

```suggestion
    perl -i -ne 'print unless /\[(X11rdp|Xvnc|console|vnc-any|sesman-any|rdp-any|neutrinordp-any)\]/ .. /^$/' $out/etc/xrdp/xrdp.ini
```
