From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perkeep: 20170505 -> 0.10.1
Date: Sat, 21 Jul 2018 15:33:10 +0000
Message-ID: <43840.rc204213629@nixpkgs.nixlore.dev>
In-Reply-To: <43840.patch.928c93ea7bf6@nixpkgs.nixlore.dev>
References: <43840@nixpkgs.nixlore.dev> <43840.patch.928c93ea7bf6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43840#discussion_r204213629
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/perkeep/default.nix b/pkgs/applications/misc/perkeep/default.nix
> @@ -1,72 +1,41 @@
> [...]
> -  postPatch = ''
> -    rm -r ./vendor/github.com/gopherjs/gopherjs/
> -    cp -a ${gopherjs} ./vendor/github.com/gopherjs/gopherjs
> -    mkdir -p ./vendor/github.com/kisielk/
> -    cp -a ${gotool} ./vendor/github.com/kisielk/gotool
> -    mkdir -p ./vendor/golang.org/x/tools/go
> -    cp -a ${gcimporter15}/go/gcimporter15 ./vendor/golang.org/x/tools/go/gcimporter15
> +  buildInputs = [ git go ];

Where does it use `git`?
