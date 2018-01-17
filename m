From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Add packages for suricata
Date: Wed, 17 Jan 2018 06:59:34 +0000
Message-ID: <33886.rc161969203@nixpkgs.nixlore.dev>
In-Reply-To: <33886.patch.81616589f57e@nixpkgs.nixlore.dev>
References: <33886@nixpkgs.nixlore.dev> <33886.patch.81616589f57e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33886#discussion_r161969203
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/ids/suricata/default.nix b/pkgs/applications/networking/ids/suricata/default.nix
> @@ -0,0 +1,135 @@
> [...]
> +    "sysconfdir=\${out}/etc"
> +  ];
> +
> +  installTargets = "install install-conf";
> +
> +  postInstall = ''
> +    wrapProgram "$out/bin/suricatasc" \
> +      --prefix PYTHONPATH : $PYTHONPATH:$(toPythonPath "$out")

I think it should be `--prefix PYTHONPATH : $(toPythonPath $out)`, seemingly $PYTHONPATH is not set. Also, consider using `wrapPython`.
