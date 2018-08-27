From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] incron: init at 0.5.12
Date: Mon, 27 Aug 2018 15:28:46 +0000
Message-ID: <45638.rc213016309@nixpkgs.nixlore.dev>
In-Reply-To: <45638.rc212812399@nixpkgs.nixlore.dev>
References: <45638@nixpkgs.nixlore.dev> <45638.rc212812399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45638#discussion_r213016309
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/incron/default.nix b/pkgs/tools/system/incron/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +    url = "https://github.com/ar-/incron/archive/0.5.12.tar.gz";
> +    sha256 = "14cgsfyl43pd86wy40m1xwr7ww023n2jyks66ngybz5s4gbhps6c";
> +  };
> +
> +  patchPhase = ''
> +    sed -i "s|PREFIX = /usr/local|PREFIX = $out|g" Makefile
> +    sed -i "s|/bin/bash|${bash}/bin/bash|g" usertable.cpp
> +    sed -i "s|/usr/local/bin:/usr/bin:/bin:/usr/X11R6/bin|/run/current-system/sw/bin|g" usertable.cpp

@srhb I've modified the PATH to better match what NixOS provides as the user path... which as you mentioned is unfortunately best guess manually reconstructing the users PATH variable. I believe this new code to be most inline with what existing users might expect if using this software, and what is most aligned with the intention of the software developer.
