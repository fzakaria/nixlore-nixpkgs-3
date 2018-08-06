From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] singularity-tools: create required bind points
Date: Mon, 06 Aug 2018 11:58:19 +0000
Message-ID: <44075.c410684062@nixpkgs.nixlore.dev>
In-Reply-To: <44075@nixpkgs.nixlore.dev>
References: <44075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44075#issuecomment-410684062
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You should be able to set `meta` the same way as in `stdenv.mkDerivation`:

```
nix-repl> (runCommand "foo" { meta.maintainers = ["foo"]; } "echo test > $out" ).meta.maintainers
[ "foo" ]
```
