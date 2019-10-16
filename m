From: "mmahut" <mmahut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sshping: init at 0.1.4
Date: Wed, 16 Oct 2019 19:19:03 +0000
Message-ID: <71019.rc335662680@nixpkgs.nixlore.dev>
In-Reply-To: <71019.patch.42738dbb9e88@nixpkgs.nixlore.dev>
References: <71019@nixpkgs.nixlore.dev> <71019.patch.42738dbb9e88@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71019#discussion_r335662680
X-GitHub-Login: mmahut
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

Why not to use the upstream's Makefile?
