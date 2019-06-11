From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] shelldap: init at 1.4.0
Date: Tue, 11 Jun 2019 18:10:06 +0000
Message-ID: <56933.rc292592678@nixpkgs.nixlore.dev>
In-Reply-To: <56933.rc291034383@nixpkgs.nixlore.dev>
References: <56933@nixpkgs.nixlore.dev> <56933.rc291034383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56933#discussion_r292592678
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

Ok thanks. I corrected it back to 555.
