From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] notary: init at 0.5.1
Date: Fri, 12 Jan 2018 13:34:20 +0000
Message-ID: <32712.rc161222236@nixpkgs.nixlore.dev>
In-Reply-To: <32712.rc161221825@nixpkgs.nixlore.dev>
References: <32712@nixpkgs.nixlore.dev> <32712.rc161221825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32712#discussion_r161222236
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/notary/default.nix b/pkgs/tools/security/notary/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +  version = "0.4.3";
> +  gitcommit = "9211198";
> +
> +  src = fetchgit {
> +    url = "https://github.com/theupdateframework/notary";
> +    rev = "refs/tags/v${version}";
> +    sha256 = "1max6rgangmw892l8zpijhx5bj9zllqim457k1dq7vf1mzybihr6";
> +    leaveDotGit = true;

It should be possible to set `make GITCOMMIT=<hash> GITUNTRACKEDCHANGES= ` and get rid of the git repository:
https://github.com/theupdateframework/notary/blob/master/Makefile#L8
