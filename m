From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] certbot: 0.9.3 -> 0.10.2
Date: Fri, 10 Feb 2017 16:35:49 +0000
Message-ID: <22239.rc100572141@nixpkgs.nixlore.dev>
In-Reply-To: <22239.patch.a75850bedda0@nixpkgs.nixlore.dev>
References: <22239@nixpkgs.nixlore.dev> <22239.patch.a75850bedda0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22239#discussion_r100572141
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/certbot/0.10.nix b/pkgs/tools/admin/certbot/0.10.nix
> @@ -0,0 +1,52 @@
> [...]
> +  patchPhase = ''
> +    substituteInPlace certbot/notify.py --replace "/usr/sbin/sendmail" "/var/setuid-wrappers/sendmail"
> +    substituteInPlace certbot/util.py --replace "sw_vers" "/usr/bin/sw_vers"
> +  '';
> +
> +  postInstall = ''
> +    for i in $out/bin/*; do
> +      wrapProgram "$i" --prefix PYTHONPATH : "$PYTHONPATH" \

`buildPythonApplication` already creates wrappers that set `PYTHONPATH` in the `fixupPhase`, so there shouldn't be any need for including PYTHONPATH here.

Furthermore, never use `--prefix PYTHONPATH` because this can break in case you have a `PYTHONPATH` set in your environment.
