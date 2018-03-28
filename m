From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] diskrsync: add ssh to PATH
Date: Wed, 28 Mar 2018 09:08:29 +0000
Message-ID: <37969.rc177684396@nixpkgs.nixlore.dev>
In-Reply-To: <37969.rc177676165@nixpkgs.nixlore.dev>
References: <37969@nixpkgs.nixlore.dev> <37969.rc177676165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37969#discussion_r177684396
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/diskrsync/default.nix b/pkgs/tools/backup/diskrsync/default.nix
> @@ -1,27 +1,41 @@
> [...]
> +  buildInputs = [ makeWrapper ];
>  }
> +''
> +  mkdir -p $out/bin
> +  makeWrapper                  \
> +    ${diskrsync}/bin/diskrsync \
> +    $out/bin/diskrsync         \
> +    --prefix PATH : ${openssh}/bin

But that would cause unnecessary re-compilation of the Go package when just the runtime-only dependency SSH changes. Doesn't sound right to me...
