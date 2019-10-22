From: "jqueiroz" <jqueiroz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sshping: init at 0.1.4
Date: Tue, 22 Oct 2019 06:50:15 +0000
Message-ID: <71019.rc337350450@nixpkgs.nixlore.dev>
In-Reply-To: <71019.rc335662680@nixpkgs.nixlore.dev>
References: <71019@nixpkgs.nixlore.dev> <71019.rc335662680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71019#discussion_r337350450
X-GitHub-Login: jqueiroz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/sshping/default.nix b/pkgs/tools/networking/sshping/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +    rev = "v${version}";
> +    sha256 = "0p1fvpgrsy44yvj44xp9k9nf6z1fh0sqcjvy75pcb9f5icgms815";
> +  };
> +
> +  buildInputs = [ libssh ];
> +
> +  buildPhase = ''
> +      g++ -Wall -I ext/ -o bin/sshping src/sshping.cxx -lssh

The upstream Makefile has a hardcoded path for libssh.h (/usr/include/libssh/libssh.h). Since the build a single command, I think it's slightly simpler to have it here than it would be to fix the Makefile.
