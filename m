From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] shelldap: init at 1.4.0
Date: Fri, 07 Jun 2019 04:11:26 +0000
Message-ID: <56933.rc291446951@nixpkgs.nixlore.dev>
In-Reply-To: <56933.rc291034383@nixpkgs.nixlore.dev>
References: <56933@nixpkgs.nixlore.dev> <56933.rc291034383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56933#discussion_r291446951
X-GitHub-Login: peterhoeg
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

> Nevermind, I tried to set it to 755, and it goes back to 555 automatically. I guess nixos already prevent readable store, but I'd be curious to know why 755 is recommanded here.

In the store, it's 555 and not 755, correct. The write bit makes no sense.

The reason for specifying the mode as part of the installation, is simply that some installs do not set the permissions properly, so if we're specific, we are less likely to hit problems down the road.
