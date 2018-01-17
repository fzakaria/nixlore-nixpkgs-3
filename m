From: "joncfoo" <joncfoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rstudio: 1.1.383 -> 1.1.414
Date: Wed, 17 Jan 2018 23:22:10 +0000
Message-ID: <33901.c358483268@nixpkgs.nixlore.dev>
In-Reply-To: <33901@nixpkgs.nixlore.dev>
References: <33901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33901#issuecomment-358483268
X-GitHub-Login: joncfoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sifmelcara it doesn't look like rstudio uses the updated rsconnect that you've updated

I'm using the master branch of nixpkgs & installed rstudio via: `nix-env -f ~/src/nixpkgs -i -E 'f: let pkgs = (f {system = "x86_64-linux";}); in pkgs.rstudioWrapper.override { packages = [ pkgs.rPackages.PKI pkgs.rPackages.RCurl ]; }'`

In the ide I see:

```
> packageVersion("rsconnect")
[1] ‘0.8.5’
```

thoughts?
