From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GCC fails because argument list created by nix is too long
Date: Fri, 01 Jun 2018 12:47:30 +0000
Message-ID: <41340.c393869874@nixpkgs.nixlore.dev>
In-Reply-To: <41340@nixpkgs.nixlore.dev>
References: <41340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41340#issuecomment-393869874
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can see the duplicated `-L` paths already in `echo $NIX_LDFLAGS` in `nix-shell`.

The nixpkgs manual says
>  Bintools Wrapper's setup hook causes any `lib` and `lib64` subdirectories to be added to `NIX_LDFLAGS`.

but I haven't quite found yet where it's done and whether we can dedupe it there.
