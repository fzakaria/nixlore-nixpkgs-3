From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] shelldap: init at 1.4.0
Date: Thu, 06 Jun 2019 07:17:38 +0000
Message-ID: <56933.rc291048105@nixpkgs.nixlore.dev>
In-Reply-To: <56933.rc291034383@nixpkgs.nixlore.dev>
References: <56933@nixpkgs.nixlore.dev> <56933.rc291034383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56933#discussion_r291048105
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/shelldap/default.nix b/pkgs/tools/misc/shelldap/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  };
> +  buildInputs = with perlPackages; [ perl YAMLSyck NetLDAP AlgorithmDiff IOSocketSSL AuthenSASL TermReadLineGnu TermShell ];
> +  prePatch = ''
> +    touch Makefile.PL
> +  '';
> +  installPhase = ''
> +    runHook preInstall
> +    install -D shelldap $out/bin/shelldap

Why is it required if the file was already executable before? When I list it it is actually executable:

    -r-xr-xr-x 1 me me 62748 janv.  1  1970 result/bin/shelldap

Also, why 755 and not 555? I though the nix store should be readonly? For what I tried it's 555 for the other programs:

    $ ls /nix/store/z5r5s8ccp7hlxkmaijhdikppcawa6d0p-gnutar-1.30/bin -l
    -r-xr-xr-x 1 leo leo 470240 janv.  1  1970 tar

Nevermind, I tried to set it to 755, and it goes back to 555 automatically. I guess nixos already prevent readable store, but I'd be curious to know why 755 is recommanded here.

I pushed the `-m755` version.
