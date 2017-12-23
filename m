From: "berce" <berce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] rhvoice: init at 0.5
Date: Sat, 23 Dec 2017 09:06:38 +0000
Message-ID: <32979.rc158579450@nixpkgs.nixlore.dev>
In-Reply-To: <32979.rc158563531@nixpkgs.nixlore.dev>
References: <32979@nixpkgs.nixlore.dev> <32979.rc158563531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32979#discussion_r158579450
X-GitHub-Login: berce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/rhvoice/default.nix b/pkgs/applications/audio/rhvoice/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +            '
> +    substituteInPlace SConstruct --replace 'else:
> +            env["BUILDDIR"]=BUILDDIR
> +    ' 'else:
> +            env["BUILDDIR"]=BUILDDIR
> +            env["RPATH"]="'$out'/lib"
> +    '
> +    find "./" '!' -newermt '1980-01-01' -exec touch -d '1980-01-02' '{}' '+'

 2. Some data is being zipped. Zip can't handle files from 1970.
