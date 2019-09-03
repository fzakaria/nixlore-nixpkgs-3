From: "mstarzyk" <mstarzyk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tab: init at 7.1
Date: Tue, 03 Sep 2019 20:47:15 +0000
Message-ID: <67965.rc320470964@nixpkgs.nixlore.dev>
In-Reply-To: <67965.rc320096124@nixpkgs.nixlore.dev>
References: <67965@nixpkgs.nixlore.dev> <67965.rc320096124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67965#discussion_r320470964
X-GitHub-Login: mstarzyk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/tab/default.nix b/pkgs/tools/text/tab/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +  buildInputs = [ python2 ];
> +
> +  doCheck = true;
> +
> +  checkPhase = ''make test'';
> +
> +  installPhase = ''

1. Added hooks. Thanks.
2. Yes, 2 lines can be combined,  what would be an advantage of that solution, besides saving one line :) ?
3. Yes, there are docs, but "make install" does not install them, and also [installation instruciton](https://tkatchev.bitbucket.io/tab/docs.html#compiling-and-installing) says to just copy the excutable. Man page would be useful, but there isn't one. There is quite extensive help from the excutable though (`tab -h`).
