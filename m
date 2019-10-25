From: "lschuermann" <lschuermann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythondialog: init at 3.4.0
Date: Fri, 25 Oct 2019 14:10:33 +0000
Message-ID: <68636.rc339072368@nixpkgs.nixlore.dev>
In-Reply-To: <68636.patch.026b43042c16@nixpkgs.nixlore.dev>
References: <68636@nixpkgs.nixlore.dev> <68636.patch.026b43042c16@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68636#discussion_r339072368
X-GitHub-Login: lschuermann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pythondialog/default.nix b/pkgs/development/python-modules/pythondialog/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  patchPhase = ''
> +    substituteInPlace dialog.py --replace ":/bin:/usr/bin" ":$out/bin"
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "A Python interface to the UNIX dialog utility and mostly-compatible programs";
> +    homepage = "http://pythondialog.sourceforge.net/";
> +    license = licenses.lgpl3;

You can add yourself as a maintainer here if you like.
